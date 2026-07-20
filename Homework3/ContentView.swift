//
//  ContentView.swift
//  Homework3
//
//  Created by Guofeng Luo on 2026/7/21.
//

import SwiftUI

// MARK: - 進入點

struct ContentView: View {
    var body: some View {
        AboutView()
    }
}

// MARK: - 主畫面（可上下捲動的 About 頁面）

struct AboutView: View {
    // 控制淺色 / 深色模式的開關狀態
    @State private var isDarkMode = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                // 淺色 / 深色模式切換開關
                ModeToggle(isDarkMode: $isDarkMode)
                    .padding(.horizontal)

                // 吸睛標題橫幅
                HeaderView()

                // 遊戲介紹
                VStack(alignment: .leading, spacing: 12) {
                    SectionTitle(title: "遊戲介紹", systemImage: "text.book.closed.fill")
                    Text("「誰是臥底」是一款超熱門的派對推理遊戲。開局時，多數玩家會拿到相同的詞語，少數「臥底」則拿到相似但不同的詞。大家輪流用一句話描述自己的詞，卻不能直接說破，接著投票找出可疑的臥底。考驗你的觀察力、演技與嘴砲功力！")
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .lineSpacing(6)
                }
                .padding(.horizontal)

                // 三種身分
                VStack(alignment: .leading, spacing: 16) {
                    SectionTitle(title: "三種身分", systemImage: "person.3.fill")

                    RoleCard(
                        imageName: "civilian",
                        roleName: "平民",
                        goal: "拿到相同的詞，人數最多。目標是揪出隱藏在其中的臥底，把他票出局！",
                        accentColor: .blue,
                        iconName: "checkmark.shield.fill"
                    )

                    RoleCard(
                        imageName: "spy",
                        roleName: "臥底",
                        goal: "拿到相似但不同的詞，人數最少。目標是偽裝成平民、混淆視聽，撐到最後就獲勝！",
                        accentColor: .red,
                        iconName: "eye.trianglebadge.exclamationmark.fill"
                    )

                    RoleCard(
                        imageName: "blank",
                        roleName: "白板",
                        goal: "什麼詞都沒拿到。只能靠聆聽別人的描述來偽裝自己，並試著猜出真正的主題詞。",
                        accentColor: .orange,
                        iconName: "questionmark.circle.fill"
                    )
                }
                .padding(.horizontal)

                // 遊戲流程
                VStack(alignment: .leading, spacing: 14) {
                    SectionTitle(title: "遊戲流程", systemImage: "list.number")

                    RuleRow(number: 1, text: "每位玩家抽取身分並看到自己的詞語（臥底與白板保密）。")
                    RuleRow(number: 2, text: "輪流用一句話描述自己的詞，不能直接說出關鍵字。")
                    RuleRow(number: 3, text: "所有人一起討論、找出誰的描述最可疑。")
                    RuleRow(number: 4, text: "投票淘汰得票最高的玩家，並公布其身分。")
                    RuleRow(number: 5, text: "臥底全被票出則平民獲勝；臥底存活到最後則臥底獲勝！")
                }
                .padding(.horizontal)

                // 結尾
                Text("準備好揪出臥底了嗎？🕵️")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundStyle(.tint)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.vertical, 24)
            }
            .padding(.vertical)
        }
        // 依開關狀態套用整個畫面的淺色 / 深色模式
        .preferredColorScheme(isDarkMode ? .dark : .light)
        .background(Color(.systemBackground))
        .animation(.easeInOut, value: isDarkMode)
    }
}

// MARK: - 淺色 / 深色模式切換開關（用 property 客製的自訂 view）

struct ModeToggle: View {
    // 用 Binding 與父層的狀態連動
    @Binding var isDarkMode: Bool

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: isDarkMode ? "moon.stars.fill" : "sun.max.fill")
                .font(.title2)
                .foregroundStyle(isDarkMode ? .yellow : .orange)

            Text(isDarkMode ? "深色模式" : "淺色模式")
                .font(.headline)
                .foregroundStyle(.primary)

            Spacer()

            Toggle("切換深色模式", isOn: $isDarkMode)
                .labelsHidden()
                .tint(.indigo)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.secondarySystemBackground))
        )
    }
}

// MARK: - 吸睛標題橫幅

struct HeaderView: View {
    var body: some View {
        ZStack {
            // 漸層背景
            RoundedRectangle(cornerRadius: 24)
                .fill(
                    LinearGradient(
                        colors: [.purple, .indigo, .black],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            VStack(spacing: 12) {
                Image(systemName: "theatermasks.fill")
                    .font(.system(size: 56))
                    .foregroundStyle(.white)
                    .shadow(color: .black.opacity(0.4), radius: 6, x: 0, y: 4)

                Text("誰是臥底")
                    .font(.system(size: 44, weight: .heavy, design: .rounded))
                    .foregroundStyle(.white)

                Text("Who Is The Undercover?")
                    .font(.headline)
                    .fontWeight(.medium)
                    .foregroundStyle(.white.opacity(0.85))
            }
            .padding(.vertical, 40)
        }
        .frame(height: 240)
        .padding(.horizontal)
        .shadow(color: .purple.opacity(0.3), radius: 12, x: 0, y: 8)
    }
}

// MARK: - 角色卡（用 property 客製的自訂 view，重複使用三次）

struct RoleCard: View {
    let imageName: String
    let roleName: String
    let goal: String
    let accentColor: Color
    let iconName: String

    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            // 身分牌圖片（asset）
            Image(imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 90, height: 120)
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(accentColor, lineWidth: 3)
                )
                .shadow(color: accentColor.opacity(0.4), radius: 6, x: 0, y: 4)

            // 文字說明
            VStack(alignment: .leading, spacing: 8) {
                HStack(spacing: 6) {
                    Image(systemName: iconName)
                        .foregroundStyle(accentColor)
                    Text(roleName)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundStyle(accentColor)
                }

                Text(goal)
                    .font(.subheadline)
                    .foregroundStyle(.primary)
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(accentColor.opacity(0.08))
        )
    }
}

// MARK: - 步驟規則列（用 property 客製的自訂 view）

struct RuleRow: View {
    let number: Int
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            // 步驟徽章
            ZStack {
                Circle()
                    .fill(.tint)
                    .frame(width: 32, height: 32)
                Text("\(number)")
                    .font(.headline)
                    .foregroundStyle(.white)
            }

            Text(text)
                .font(.body)
                .foregroundStyle(.primary)
                .lineSpacing(4)
                .fixedSize(horizontal: false, vertical: true)

            Spacer(minLength: 0)
        }
    }
}

// MARK: - 區塊標題（用 property 客製的自訂 view）

struct SectionTitle: View {
    let title: String
    let systemImage: String

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: systemImage)
                .font(.title2)
                .foregroundStyle(.tint)
            Text(title)
                .font(.title)
                .fontWeight(.bold)
                .foregroundStyle(.primary)
        }
    }
}

#Preview {
    ContentView()
}
