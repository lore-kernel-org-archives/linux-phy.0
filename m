Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F916606A337
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 10:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1yDfRiM1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fcZ0m9Iq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yf8za66pL7ovjIJhdaAhQi/yJgCvfhzh4BI2AJbkhGg=; b=1yDfRiM1Si9k+NxBad5ZGAU+2V
	by8SsgW2Wk4qg5RKYJaCD2agPV7vzkXNioOl4AfyjGc65DFIPCf8WJKufyIFJ/50COeLlRtlDrDJX
	Ej3meAMaTeWWIv7bkgrxCH7+SyAuKfZXFQJZpgrdI4fAOuJwJppfITnbSqiA7PaGGhzdl+/UQXPl3
	Q4/0Uawe377u2EdJ1mzCMq2j7rzLviUt4NLd/rl1/ZuhSM9ULlT9n5MkOz7qImGhUmgryqrXt8yj/
	E4QxNEHoO7IVjhMs+qTNF0TNyDW8Vh0sKZQ8Lhgl54LfftU0TEYjv9+K3nL3wbpJ9fXkNB91CJvBx
	ZTQc7TjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmJh-0000000DOph-3ytj;
	Wed, 16 Dec 2026 10:33:01 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmJg-0000000DOnk-0HnT
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 10:33:01 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso2195133a12.1
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 02:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417178; x=1798021978; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iqI23iLlZC3r1a2TmyY5rvs8rubynmZ77j2kJp+Oja0=;
        b=fcZ0m9Iq8WnmVxVWcATQ2f3AvG1Yr9IKgdrS1LnceaUhclg0RARxL0pdjzm/o3u5aa
         bBnsoXoR3ZkMCh9Ms3wNDuph5hF/cx7kl9kNPd8RGZINRb6ZB31RzmBM+1069p1ibS/F
         Au7x97HMgP+ygEyg8m+QoPuA5VGnY2usJ5qA/Btwhap/w/LUYXllJkmell76jkzrHZr2
         amAQYosvBsZ5vxe9bO9kDkvcG599owKs+Og4qm0PBM56FT6PT2y05a7ZJqCAk/7O1uWJ
         7k+jN62Tqot6NckwHRrPiMIMrsTrFYa0jbHt4MUpsdMbs9rHYXTPwSiMPcnB62EIH2On
         pVIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417178; x=1798021978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iqI23iLlZC3r1a2TmyY5rvs8rubynmZ77j2kJp+Oja0=;
        b=onlGzyzcBV25mwF0i4XQJVPVqIIm01AnGPT2inDQPJd1wdekCwn2Cp1AeZ2r09tFZp
         XscH6/lyTUzskDDRYDlbbxh11oSS3yBsdr8aGjFEADn5GFbqRIhBOLUxl2PILhqXJGDy
         Al8NUyU+y/40f6ZTEk5uFMqO9zYHPSl0seDPVMaqc5eU6oemOMuMR981WJgJ3MsCuWr+
         SH4f69MDjnDyTgvf4cDSiMQWYsFiMcxNudfJFl99W7Iz841WUzqXydO1iojarYs3J/38
         c8Gz0wuZdf5L9glcvPY0uErD7pi2opsC/m1r39CJBKhOPahq2oJMfg8wxBYyvafJFo2q
         UeUA==
X-Forwarded-Encrypted: i=1; AL+hErEVmhx04DbtlvHpATrlDaK3sfSrQTSrEbNgSCuhLC5JHsmOQk51WQztcW6FFF8UFI5eunQLCjUAFiE=@lists.infradead.org
X-Gm-Message-State: AB4q+uELqUhK5rZ8JNGFYOsJwIPxHK7p0pTovQgWbSF8Wm8bKhW4wMlL
	TDQql9EEzBULCiafAynr4XvIahy1HWh6+DeU0mKVkCtKtd6j8Tde3bL9AAp5+ze6ODE=
X-Gm-Gg: AZFdTZeTDWlBBbcfAaqxit+oe2rNaAhJU+X75254/P3aHFfUNXIiFQxbF9YH4ZSvOSp
	EUy1q9Oi85HrgDurPtrDLyp3hxbEXdwhhsh7UzLL7NPj77lZG47X0PljfUa/nBGvxbUvFof5s7S
	wIjNoSRyeME/f4j9pTHngh385A+9rGt8ULo9A7E48gX3jXU7EpqTYjeeLEyXfsJLFE0GsQ7KnMy
	6KJgeN1wBJMBfrztoJphqkPB8xmOcfaE+FCyal6K9jrxv2eA2tWAhdjZOO0gygyCSODpifNGtFW
	hCnp4t1U1tNtojmKNqSoKrT629pN5PzlYb+H6mn9gfmgTO34dPUKfwP8prpYyE9K3c4GmpMBKaX
	olddbo9kgp2EWJ0VXjC1oK13NgiIFB0cBhvLx0V7DA0AhPDy+KPI6EA2sW6r4SUHbFWroaVebVF
	ZM3dhX/aJ7iHWR5TN8U3eGFJ7MxiMHbUpCU452ogHbMIEJxIwm2/+CyK2NjSEhmD9z1xeTQQ/87
	+ZL9G6/pMQGt0YuoprlBo3ivOGi5yt6iwtOhGkOtl6yArPtL7J5UI2vmjAPJY+LCFoZKkLiHBtw
	/TssRupOI2IeOPphHwY3cqwH+jqpqEnn/1yuqA==
X-Received: by 2002:a05:6402:4594:b0:6bd:304c:688f with SMTP id 4fb4d7f45d1cf-6c96048dfbcmr1151011a12.8.1797417177669;
        Wed, 16 Dec 2026 02:32:57 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:32:57 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	jonathan@marek.ca,
	lumag@kernel.org,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH v3 3/3] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
Date: Wed, 16 Dec 2026 13:32:43 +0300
Message-ID: <20261216103243.345527-4-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216103243.345527-1-admin@mswin.me>
References: <20261216103243.345527-1-admin@mswin.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_023300_213559_20BA72D0 
X-CRM114-Status: GOOD (  13.00  )
X-Spam-Score: -1.0 (-)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-23.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both SC8180X DSI PHYs are v4.0, as described in the downstream
SDMshrike device tree. The generic qcom,dsi-phy-7nm compatible selects
the v4.1 configuration in the MSM DSI PHY driver. On the Huawei
MateBook E Go LTE this leaves the panel displaying noise even though
both DSI hosts bind and the CRTC is active.

Use the SC8180X compatible with qcom,dsi-phy-7nm-8150 as the fallback
for both PHYs. The SM8150 v4.0 settings restore readable output at
1600x2560 at 60 Hz.

Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
v3: Put the SC8180X compatible first on both PHYs, as suggested by
    Krzysztof Kozlowski.

The visual comparison used a local board DT on v7.4-rc3 with the
SM8150 compatible alone. A probe-time PLL warning remained.

With both local PHY compatible overrides removed, the only changes
from the previously booted gaokun2 tree were the two compatible
properties. Both PHYs remained enabled.

An arm64 QEMU test on linux-qclaptops b46f2b89ca3d unflattened the
DTBs as detached trees and used the registered msm_dsi_phy driver's
match table. For each PHY, of_device_get_match_data() returned the
same configuration pointer for v3 and the previously booted DTB.
The old generic compatible selected v4.1. The SC8180X string alone
did not match. This did not exercise PHY probe, PLL lock or scanout.
The v3 pair has not been tested on the tablet.

An OpenAI coding assistant compared the sources and test records,
prepared this patch and message, and ran the host and QEMU checks.

 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index bbdca7d0..1b8e2417 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -3183,7 +3183,8 @@ opp-358000000 {
 			};
 
 			mdss_dsi0_phy: phy@ae94400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,sc8180x-dsi-phy-7nm",
+					     "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae94400 0 0x200>,
 				      <0 0x0ae94600 0 0x280>,
 				      <0 0x0ae94900 0 0x260>;
@@ -3253,7 +3254,8 @@ mdss_dsi1_out: endpoint {
 			};
 
 			mdss_dsi1_phy: phy@ae96400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,sc8180x-dsi-phy-7nm",
+					     "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae96400 0 0x200>,
 				      <0 0x0ae96600 0 0x280>,
 				      <0 0x0ae96900 0 0x260>;

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
