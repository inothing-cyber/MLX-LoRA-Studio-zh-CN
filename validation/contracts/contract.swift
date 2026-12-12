import Foundation

@main struct ContractProbe {
    static func main() throws {
        var records: [[String: Any]] = []
        func add(_ name: String, _ data: Data) throws {
            records.append(["name":name,"spec":try JSONSerialization.jsonObject(with:data)])
        }
        for mode in TrainMode.allCases {
            for type in TrainType.allCases {
                for quant in Quantization.allCases {
                    var config=TrainingConfig()
                    config.trainMode=mode
                    config.trainType=type
                    config.quantization=quant
                    config.model="owner/model"
                    config.data="/tmp/数据/data"
                    config.datasetSystemPrompt="Preserve SFT, token and 中文 exactly."
                    config.seed=123
                    try add("\(mode.rawValue)/\(type.rawValue)/\(quant.rawValue)", config.runSpecData(adapterPath:"/tmp/适配器"))
                }
            }
        }
        for objective in DSLALossType.allCases {
            for pooling in DSLALatentPooling.allCases {
                for variant in DSLALatentVariant.allCases {
                    var config = TrainingConfig()
                    config.trainMode = .dsla
                    config.dslaLoss = objective
                    config.latentPooling = pooling
                    config.latentVariant = variant
                    config.latentLayer = "middle"
                    config.latentWeight = 0.35
                    config.latentMargin = 0.08
                    config.latentGamma = 12
                    config.recurrenceChunkSize = 32
                    try add("dsla/\(objective.rawValue)/\(pooling.rawValue)/\(variant.rawValue)", config.runSpecData())
                }
            }
        }
        for route in KLPORoute.allCases {
            for estimator in KLPOKLEstimator.allCases {
                var config = TrainingConfig()
                config.trainMode = .klpo
                config.klpoRoute = route
                config.klpoKLEstimator = estimator
                config.klpoMCSamples = 16
                config.klpoTopK = 64
                config.klpoTailFloor = 0.00001
                config.stopOnBadMetric = false
                try add("klpo/\(route.rawValue)/\(estimator.rawValue)", config.runSpecData())
            }
        }
        var online = TrainingConfig()
        online.trainMode = .onlineDPO
        online.microBatchSize = 3
        try add("judge/micro-batch", online.runSpecData())
        for optimizer in OptimizerKind.allCases {
            var config=TrainingConfig();config.optimizer=optimizer
            try add("optimizer/\(optimizer.rawValue)",config.runSpecData())
        }
        for loss in SFTLossType.allCases {
            var config=TrainingConfig();config.sftLossType=loss
            try add("loss/\(loss.rawValue)",config.runSpecData())
        }
        for family in ModelFamily.allCases {
            var config=TrainingConfig();config.modelFamily=family;config.vlmModel="owner/vlm"
            try add("family/\(family.rawValue)",config.runSpecData())
        }
        for target in HFUploadTarget.allCases {
            try add("upload/\(target.rawValue)",HFUploadConfig().runSpecData(target:target))
        }
        for kind in SyntheticKind.allCases {
            var config=SyntheticConfig();config.kind=kind
            try add("synthetic/\(kind.rawValue)",config.runSpecData(outputDir:"/tmp/生成数据"))
        }
        let result=try JSONSerialization.data(withJSONObject:records,options:[.sortedKeys])
        FileHandle.standardOutput.write(result)
    }
}
