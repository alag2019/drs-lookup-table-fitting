% Recover skin composition from a noisy synthetic spectrum measured 1 mm from the source.
clear; close all; rng(1); lut = build_lut(logspace(-2.7,0.7,45),linspace(0.5,8,40),1,1.4); m = fit_lut(lut);
fprintf('table fit: largest error %.2f %%\n',100*m.err); lam = (450:5:800).'; true = [0.03 0.75 0.004 3.5 1.3];
[a,s] = tissue_optics(lam,true); R = dipole_reflectance(1,a,s,1.4).*(1+0.01*randn(size(lam))); [p,Rf,se] = fit_spectrum(lam,R,m);
nm = {'blood fraction','oxygen saturation','melanosome fraction','scattering a (1/mm)','scattering power b'};
for k = 1:5, fprintf('%-22s true %.4f   fitted %.4f +- %.4f\n',nm{k},true(k),p(k),se(k)); end
figure('Color','w','Position',[100 100 950 360]); subplot(1,2,1); surf(lut.musp,lut.mua,log10(lut.R),'EdgeColor','none'); set(gca,'YScale','log'); view(0,90); axis tight; colorbar;
xlabel('\mu_s'' (1/mm)'); ylabel('\mu_a (1/mm)'); title('log_{10} reflectance table, 1 mm from the source');
subplot(1,2,2); semilogy(lam,R,'.',lam,Rf,'r','LineWidth',1.3,'MarkerSize',9); grid on; xlabel('wavelength (nm)'); ylabel('reflectance (1/mm^2)'); legend('synthetic data, 1 % noise','fit','Location','southeast'); saveas(gcf,'example.png');
