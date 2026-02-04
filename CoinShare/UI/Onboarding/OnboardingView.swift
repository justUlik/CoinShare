//
//  OnboardingView.swift
//  CoinShare
//
//  Created by Ulyana Eskova on 01.02.2026.
//

import SwiftUI
import PhotosUI

struct OnboardingView: View {
    @EnvironmentObject var appState: AppState
    let deps: Dependencies

    @State private var name: String = ""
    @State private var pickerItem: PhotosPickerItem?
    @State private var photoData: Data?
    @State private var isSaving = false

    private var trimmedName: String {
        name.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var canStart: Bool {
        trimmedName.count >= 2
    }

    // Цвет фона #0A0903
    private let bgColor = Color(red: 10.0/255.0, green: 9.0/255.0, blue: 3.0/255.0)

    var body: some View {
        GeometryReader { geo in
            // 1/5 экрана — высота плашки
            let pillHeight = geo.size.height * 0.20

            ZStack(alignment: .top) {
                bgColor.ignoresSafeArea()

                // ====== CONTENT ======
                VStack(spacing: 0) {
                    // резервируем место под плашку
                    Spacer().frame(height: pillHeight)

                    // отступ между плашкой и аватаркой = 80
                    Spacer().frame(height: 80)

                    // сам контент НЕ центрируем спейсерами сверху/снизу,
                    // иначе аватар "плывёт" и уезжает вниз.
                    VStack(spacing: 0) {
                        avatarBlock
                        Spacer().frame(height: 24)  
                        addPhotoButton
                        Spacer().frame(height: 42)
                        nameField
                    }

                    Spacer()
                }

                
                topPill(height: pillHeight, safeTop: geo.safeAreaInsets.top)
            }
            
            .safeAreaInset(edge: .bottom) {
                PrimaryCapsuleButton(
                    title: isSaving ? "..." : "Стартуем",
                    isEnabled: canStart && !isSaving
                ) {
                    Task { await start() }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 22)
            }
        }
        .onChange(of: pickerItem) { _, newValue in
            guard let newValue else { return }
            Task { await loadPhoto(newValue) }
        }
        .onAppear {
            if let p = appState.profile {
                name = p.name
                photoData = p.photoData
            }
        }
    }


    @ViewBuilder
    private func topPill(height: CGFloat, safeTop: CGFloat) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 40, style: .continuous)
                .fill(Color.white)
                .frame(maxWidth: .infinity)
                .frame(height: height)
                .ignoresSafeArea(edges: .top)

            VStack(spacing: 0) {
                Spacer().frame(height: safeTop)

                Spacer()

                Text("CoinShare")
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundStyle(Color(red: 10/255, green: 9/255, blue: 3/255))
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.horizontal, 16)

                Spacer()
            }
            .frame(height: height)
        }
        .frame(height: height)
    }

    
    @ViewBuilder
    private var avatarBlock: some View {
        ZStack {
            if let photoData,
               let ui = UIImage(data: photoData) {
                Image(uiImage: ui)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 82, height: 82)
                    .clipShape(Circle())
            } else {
                ZStack {
                    Circle()
                        .fill(Color(red: 0.95, green: 0.25, blue: 0.45))

                    if trimmedName.isEmpty {
                        Image(systemName: "figure.arms.open")
                            .font(.system(size: 30, weight: .semibold))
                            .foregroundStyle(.black)
                    } else {
                        Text(String(trimmedName.prefix(1)).uppercased())
                            .font(.system(size: 34, weight: .bold))
                            .foregroundStyle(.black)
                    }
                }
                .frame(width: 82, height: 82)
            }
        }
    }

    
    private var addPhotoButton: some View {
        PhotosPicker(selection: $pickerItem, matching: .images) {
            Text("Добавить фото")
                .font(.system(size: 14, weight: .regular))
                .foregroundStyle(Color.white)
        }
    }

    
    private var nameField: some View {
        TextField("", text: $name, prompt: Text("Твоё имя").foregroundStyle(.white.opacity(0.35)))
            .font(.system(size: 44, weight: .bold))
            .foregroundStyle(.white)
            .multilineTextAlignment(.center)
            .autocorrectionDisabled()
            .textInputAutocapitalization(.words)
            .padding(.horizontal, 18)
    }

    
    @MainActor
    private func loadPhoto(_ item: PhotosPickerItem) async {
        if let data = try? await item.loadTransferable(type: Data.self) {
            photoData = data
        }
    }

    @MainActor
    private func start() async {
        isSaving = true
        defer { isSaving = false }

        do {
            let profile = try await deps.profileRepo.saveName(name)
            appState.profile = profile

            if let photoData {
                let updated = try await deps.profileRepo.savePhotoData(photoData)
                appState.profile = updated
            }
        } catch {
            
        }
    }
}
