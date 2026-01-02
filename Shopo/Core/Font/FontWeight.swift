//
//  FontWeight.swift
//  Shopo
//
//  Created by Aritra on 16/11/24.
//

import UIKit

enum FontWeight {
    case regular, semibold, bold
    
    func fontWightToUIFontWeight() -> UIFont.Weight {
        switch self {
        case .regular: return .regular
        case .semibold: return .semibold
        case .bold:  return .bold
        }
    }
}

