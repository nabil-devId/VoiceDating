//
//  AppTheme.swift
//  VoiceDating
//
//  Created by Ahmad Nabil on 22/09/25.
//
import SwiftUI

enum AppColor {
    static let bgPrimary = Color("BGPrimary", bundle: .main).fallback(.black)
    static let textPrimary = Color("TextPrimary", bundle: .main).fallback(.white.opacity(0.92))
    static let textSecondary = Color("TextSecondary", bundle: .main).fallback(.white.opacity(0.6))
    static let textPurple = Color("TextPurple", bundle: .main).fallback(.white.opacity(0.6))
    static let accentPurple = Color("AccentPurple", bundle: .main).fallback(.purple)
    static let accentGreen  = Color("AccentGreen",  bundle: .main).fallback(.green)
    static let barColor  = Color("BarColor",  bundle: .main).fallback(.black)
    static let chatTagColor  = Color("ChatTagColor",  bundle: .main).fallback(.accentPurple)
    static let tagSecondaryColor = Color("TagSecondaryColor", bundle: .main).fallback(.textSecondary)
}

extension Color {
  /// Use a named color if present, otherwise fall back to provided color.
  fileprivate func fallback(_ alt: Color) -> Color {
    // Named colors resolve to clear if missing; detect that and swap.
    let resolved = UIColor(self)
    return resolved.cgColor.alpha == 0 ? alt : self
  }
}

enum Radius {
  static let sm: CGFloat = 10
  static let md: CGFloat = 16
  static let lg: CGFloat = 24
  static let xl: CGFloat = 32
}

enum Spacing {
  static let xs: CGFloat = 4
  static let sm: CGFloat = 8
  static let md: CGFloat = 12
  static let lg: CGFloat = 16
  static let xl: CGFloat = 24
  static let xxl: CGFloat = 32
}

struct AppFont {
  static func title(_ size: CGFloat) -> Font { .system(size: size, weight: .bold, design: .rounded) }
  static func body(_ size: CGFloat) -> Font { .system(size: size, weight: .regular, design: .rounded) }
  static func medium(_ size: CGFloat) -> Font { .system(size: size, weight: .semibold, design: .rounded) }
}
