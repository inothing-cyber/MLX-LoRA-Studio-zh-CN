import SwiftUI
import AppKit

struct MCPServerView: View {
    @Bindable var store: AppStore
    @Bindable private var controller: MCPServerController
    @State private var dashboardRuns: [MCPTrainingRun] = []
    @State private var selectedRunID: String?
    @State private var isRefreshingDashboard = false

    init(store: AppStore) {
        self.store = store
        self._controller = Bindable(wrappedValue: store.mcpServer)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                HeaderView(
                    title: "MCP 服务器",
                    subtitle: "管理 mlx-lm-lora MCP 服务器和训练任务",
                    symbol: "point.3.connected.trianglepath.dotted"
                )

                serverPanel
                settingsPanel
                clientPanel
                skillsPanel
                dashboardPanel
            }
            .padding(24)
            .frame(maxWidth: 1200, alignment: .leading)
            .frame(maxWidth: .infinity, alignment: .center)
        }
        .navigationTitle("MCP 服务器")
        .task {
            await refreshDashboard()
            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(2))
                guard !Task.isCancelled else { break }
                await refreshDashboard()
            }
        }
    }

    private var serverPanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionTitle("服务器")
            HStack(spacing: 8) {
                Circle()
                    .fill(controller.isRunning ? .green : .secondary)
                    .frame(width: 9, height: 9)
                Text(controller.isRunning ? "运行中" : (controller.isInstalling ? "安装中" : "已停止"))
                    .font(.headline)
                Spacer()
                Button {
                    controller.installBackend()
                } label: {
                    Label(controller.isInstalling ? "正在安装…" : "安装或更新后端", systemImage: "arrow.down.circle")
                }
                .disabled(controller.isInstalling || controller.isRunning)

                Button {
                    if controller.isRunning { controller.stopServer() }
                    else { controller.startServer() }
                } label: {
                    Label(controller.isRunning ? "停止服务器" : "启动服务器", systemImage: controller.isRunning ? "stop.fill" : "play.fill")
                }
                .buttonStyle(.borderedProminent)
                .disabled(controller.isInstalling)
            }

            Text(StudioL10n.display(controller.status))
                .font(.callout)
                .foregroundStyle(.secondary)
                .textSelection(.enabled)

            HStack(spacing: 10) {
                Label(controller.serverURL, systemImage: "link")
                    .font(.system(.callout, design: .monospaced))
                    .textSelection(.enabled)
                Spacer()
                Button {
                    copy(controller.serverURL)
                } label: {
                    Label("复制 URL", systemImage: "doc.on.doc")
                }
                .buttonStyle(.bordered)
            }

            if !controller.serverOutput.isEmpty {
                Divider()
                ScrollView {
                    VStack(alignment: .leading, spacing: 2) {
                        ForEach(Array(controller.serverOutput.suffix(80).enumerated()), id: \.offset) { _, line in
                            Text(line)
                                .font(.system(.caption, design: .monospaced))
                                .textSelection(.enabled)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .frame(height: 120)
            }
        }
        .padding(16)
        .liquidGlass(cornerRadius: 16)
    }

    private var settingsPanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionTitle("服务器设置")
            Grid(alignment: .leading, horizontalSpacing: 14, verticalSpacing: 10) {
                GridRow {
                    Text("绑定地址（Bind address）")
                    TextField("127.0.0.1", text: $controller.bindAddress)
                        .textFieldStyle(.roundedBorder)
                    Text("客户端地址（Client address）")
                    TextField("127.0.0.1", text: $controller.clientAddress)
                        .textFieldStyle(.roundedBorder)
                }
                GridRow {
                    Text("端口（Port）")
                    TextField("8765", value: $controller.port, format: .number)
                        .textFieldStyle(.roundedBorder)
                        .frame(width: 120)
                    Text("Python")
                    TextField("/path/to/python3", text: $controller.pythonExecutable)
                        .textFieldStyle(.roundedBorder)
                }
                GridRow {
                    Text("MCP 环境（MCP environment）")
                    TextField("~/.mlx-lm-lora/studio-mcp-env", text: $controller.environmentDirectory)
                        .textFieldStyle(.roundedBorder)
                        .gridCellColumns(3)
                }
                GridRow {
                    Text("运行目录（Runs folder）")
                    TextField("~/.mlx-lm-lora/runs", text: $controller.runsDirectory)
                        .textFieldStyle(.roundedBorder)
                        .gridCellColumns(3)
                }
                GridRow {
                    Text("允许的主机（Allowed hosts）")
                    TextField("用逗号分隔主机模式，例如 192.168.1.20:*", text: $controller.allowedHosts)
                        .textFieldStyle(.roundedBorder)
                        .gridCellColumns(3)
                }
            }
            .disabled(controller.isRunning || controller.isInstalling)

            Text("MCP 软件包安装在独立的 Python 环境中，与 Studio 内置训练器分开。面板从运行目录读取服务器保存的任务文件。")
                .font(.callout)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            Divider()

            Toggle("要求 Bearer 身份验证", isOn: $controller.bearerAuthenticationEnabled)
                .disabled(controller.isRunning)
            HStack {
                Label(controller.bearerTokenIsSet ? "Bearer token 已存入钥匙串" : "未保存 Bearer token", systemImage: controller.bearerTokenIsSet ? "key.fill" : "key")
                    .font(.callout)
                    .foregroundStyle(.secondary)
                Spacer()
                Button("生成 token") { controller.generateBearerToken() }
                    .disabled(controller.isRunning)
                if controller.bearerTokenIsSet {
                    Button("复制认证标头") {
                        if let header = controller.authorizationHeaderForCopy() { copy(header) }
                    }
                    .disabled(!controller.bearerAuthenticationEnabled)
                    Button("清除") { controller.clearBearerToken() }
                        .disabled(controller.isRunning)
                }
            }
            Text("绑定地址或客户端地址只要有一项不是 localhost，就需要身份验证。启用 Bearer 身份验证后，在 agent 的 MCP 设置中使用复制的 Authorization 标头。")
                .font(.caption)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .liquidGlass(cornerRadius: 16)
    }

    private var clientPanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionTitle("连接 agent")
            Text("将正在运行的 HTTP 服务器添加到支持的 agent。请先安装对应的 CLI。")
                .font(.callout)
                .foregroundStyle(.secondary)

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 250), alignment: .top)], alignment: .leading, spacing: 10) {
                ForEach(MCPAgentClient.allCases) { client in
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text(client.title).font(.headline)
                            Spacer()
                            Image(systemName: client.symbol)
                                .foregroundStyle(.secondary)
                        }
                        Button {
                            Task { await controller.installClient(client) }
                        } label: {
                            Label("添加 MCP 连接", systemImage: "plus.circle")
                        }
                        .disabled(!controller.isRunning)

                        let connectionStatus = controller.clientStatus[client.rawValue] ?? ""
                        if !connectionStatus.isEmpty {
                            Text(StudioL10n.display(connectionStatus))
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
            }

            VStack(alignment: .leading, spacing: 6) {
                Text("其他 MCP 客户端")
                    .font(.headline)
                Text("Streamable HTTP 端点：\(controller.serverURL)")
                    .font(.system(.callout, design: .monospaced))
                    .textSelection(.enabled)
                Text("对于自行启动本地服务器的客户端，请使用 \(controller.expandedEnvironmentDirectory)/bin/mlx-lm-lora-mcp --transport stdio，并将 MLX_LM_LORA_RUNS_DIR 设为 \(controller.expandedRunsDirectory)。")
                    .font(.callout)
                    .foregroundStyle(.secondary)
                    .textSelection(.enabled)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(12)
            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
        .padding(16)
        .liquidGlass(cornerRadius: 16)
    }

    private var skillsPanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionTitle("安装训练 Skill")
            Text("将完整的 mlx-lm-lora Skill 文件夹及其参考资料下载到 agent 的 skills 目录。")
                .font(.callout)
                .foregroundStyle(.secondary)

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 250), alignment: .top)], alignment: .leading, spacing: 10) {
                ForEach(MCPAgentClient.allCases) { client in
                    skillButton(title: client.title, path: client.skillRootPath, key: client.rawValue)
                }
                skillButton(title: "社区 agent", path: "~/.agents/skills", key: "community")
            }

            Text("安装后，也可以将 Skill 文件夹复制到其他工具支持的 skills 目录。")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(16)
        .liquidGlass(cornerRadius: 16)
    }

    private var dashboardPanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                SectionTitle("实时运行面板")
                Spacer()
                Button {
                    Task { await refreshDashboard() }
                } label: {
                    Label(isRefreshingDashboard ? "正在刷新…" : "刷新", systemImage: "arrow.clockwise")
                }
                .disabled(isRefreshingDashboard)
            }

            if dashboardRuns.isEmpty {
                ContentUnavailableView(
                    "暂无 MCP 运行记录",
                    systemImage: "chart.xyaxis.line",
                    description: Text("由 agent 启动的任务会在这里显示实时状态、loss、进度和日志。")
                )
                .frame(maxWidth: .infinity, minHeight: 150)
            } else {
                VStack(spacing: 8) {
                    ForEach(dashboardRuns) { run in
                        Button {
                            selectedRunID = run.id
                        } label: {
                            runRow(run, selected: selectedRunID == run.id)
                        }
                        .buttonStyle(.plain)
                    }
                }

                if let selectedRun {
                    Divider()
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            VStack(alignment: .leading, spacing: 3) {
                                Text(selectedRun.title).font(.headline)
                                Text("\(StudioL10n.display(selectedRun.status.capitalized)) · \(selectedRun.id)")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .textSelection(.enabled)
                            }
                            Spacer()
                            if !selectedRun.adapterPath.isEmpty {
                                InfoPill(text: "Adapter 文件", symbol: "folder", openPath: selectedRun.adapterPath)
                            }
                        }
                        if !selectedRun.logTail.isEmpty {
                            ScrollView {
                                VStack(alignment: .leading, spacing: 2) {
                                    ForEach(Array(selectedRun.logTail.split(whereSeparator: \.isNewline).suffix(100).enumerated()), id: \.offset) { _, line in
                                        Text(String(line))
                                            .font(.system(.caption, design: .monospaced))
                                            .textSelection(.enabled)
                                    }
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            .frame(height: 220)
                            .padding(8)
                            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
                        }
                    }
                }
            }
        }
        .padding(16)
        .liquidGlass(cornerRadius: 16)
    }

    private func runRow(_ run: MCPTrainingRun, selected: Bool) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(run.title)
                    .font(.subheadline.weight(.semibold))
                    .lineLimit(1)
                Spacer()
                Text(StudioL10n.display(run.status.capitalized))
                    .font(.caption.weight(.medium))
                    .foregroundStyle(run.isActive ? .green : .secondary)
            }
            if let progress = run.progress {
                ProgressView(value: progress)
            }
            HStack {
                Text(run.metricsSummary)
                Spacer(minLength: 10)
                Text(run.id)
                    .lineLimit(1)
                    .truncationMode(.middle)
            }
            .font(.system(.caption, design: .monospaced))
            .foregroundStyle(.secondary)
        }
        .padding(10)
        .background(selected ? Color.accentColor.opacity(0.13) : Color.clear, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .stroke(selected ? Color.accentColor.opacity(0.55) : Color.secondary.opacity(0.14), lineWidth: 1)
        }
    }

    private var selectedRun: MCPTrainingRun? {
        if let selectedRunID, let run = dashboardRuns.first(where: { $0.id == selectedRunID }) { return run }
        return dashboardRuns.first
    }

    private func skillButton(title: String, path: String, key: String) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            Text(title).font(.headline)
            Button {
                Task { await installSkill(path: path, key: key) }
            } label: {
                Label("安装 Skill", systemImage: "arrow.down.doc")
            }
            let currentStatus = controller.skillStatus[key] ?? ""
            if !currentStatus.isEmpty {
                Text(StudioL10n.display(currentStatus))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
    }

    @MainActor
    private func refreshDashboard() async {
        isRefreshingDashboard = true
        defer { isRefreshingDashboard = false }
        let path = controller.expandedRunsDirectory
        dashboardRuns = await Task.detached(priority: .utility) {
            MCPRunDashboardReader.read(from: path)
        }.value
        if let selectedRunID, !dashboardRuns.contains(where: { $0.id == selectedRunID }) {
            self.selectedRunID = nil
        }
    }

    @MainActor
    private func installSkill(path: String, key: String) async {
        controller.setSkillStatus("正在下载 Skill…", for: key)
        do {
            let installedPath = try await MCPCommunitySkillInstaller.install(into: path)
            controller.setSkillStatus("已安装到 \(installedPath.path)", for: key)
        } catch {
            controller.setSkillStatus("无法安装 Skill：\(error.localizedDescription)", for: key)
        }
    }

    private func copy(_ text: String) {
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(text, forType: .string)
    }
}
