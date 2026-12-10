-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.AnalyticClosure.BinomialPoweredRatioMaximum

theorem wishpool_solution : wishpool_target_prop := by
  intro a ha l hl
  simpa only [GlasbyPaseman.maximumValue, GlasbyPaseman.poweredRatio,
    D5.S3.AnalyticClosure.BinomialPoweredRatioMaximum.maximumValue,
    D5.S3.AnalyticClosure.BinomialPoweredRatioLocalization.poweredRatio] using
    D5.S3.AnalyticClosure.BinomialPoweredRatioMaximum.maximum_asymptotic a ha l hl
