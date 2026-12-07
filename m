Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99461606A31D
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 05:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kp7pM0p/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XH1ym6c0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Krjjk66T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d5Tr8dGWa8w9zUvbt7Z30PcnEDP1vWJIvkg3gh8638Q=; b=Kp7pM0p/vy61o6Pv0O/nabLKBP
	leXjRiBrHrXy9SnIILUBq4KKdeyVltywLcj6AYqRpqY6qIUFxIBO6WwtxdVgrbpot7VedqfrAyAEg
	naWJyGmj/+rHgJJSKUBMW7VoNFZlXR0/jVUlZFjf4gwfeWOOKKX6+uu00gBvjN7TaPJ9TdZRD6yul
	ejDAdCo3q6TpOFIzYGWpcE1ShPVVxeSdDf/X63lVFftbeOGky35cnYeBQytHPwVvfYrufCtaQ0N0f
	XtTxxVtp8TAHIh2EJtxy4q87k91l6mfIh6Jli/62Ic22YgJqFP26gvX5mN8dDFX8fO6Vx5PAC7EFD
	+ozL50Nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQqe-00000004dT3-18v4;
	Mon, 07 Dec 2026 05:01:12 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQqG-00000004dO3-3Sb7
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 05:00:55 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746IeP2916554
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 05:00:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QxjuBHW5cRqN17pZYarRFncS1vqVJ8iaOjyvyS2LMek=; b=XH1ym6c0e+CMgZLN
	6LyHxtARFBZit2my2uSpKlhKCTMf9ZiDin/MGfjC4bq5Kpf7DUn91Auktz8gU5us
	25Pb2otxHn3suY5fFOqZn4rKmTovHPJnw+2xa6I1DN8H4lI8lSyti5G7pjYj0f4h
	IoNhJmySN5zQ/XeRNrUFCmW9zOfIXKW6EmBO1qVUwBOrX8xCpFoaRk/BmeJ4xGye
	ZbKSKeVxg+guj0SZb9YYH+4igk2/O0Fzr1uNzk1w5c/Cw8YTlpmzpc0irccjGK78
	75mrtJ+MaIcHd0yRJ4tL/p35C2N5l9IkSeyqb641+Wp5bTZ5fimlKnlYDQAlfIhp
	4f1tKA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4wske-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 05:00:48 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1405fb451so599825a12.3
        for <linux-phy@lists.infradead.org>; Sun, 06 Dec 2026 21:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619648; x=1797224448; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QxjuBHW5cRqN17pZYarRFncS1vqVJ8iaOjyvyS2LMek=;
        b=Krjjk66Td25XIViIXerzsZRkmWbV50g+nYOIK7cUgMfrVWm3jkKcioGU5yC3PqHvRX
         9K3ABVOfT6JyKtLJ/Sv1XIYwuj2CcgwIxE0j3XntrdDZ2GHc7VHTEgxjHcArtjA4GOFq
         aJ38RG8eU2IOnj1lNAZtL+bPMuX3X6oNSjSlju5vjflKZJydUB+/rC4v3QpE2jwQI+Ge
         uL4U8xJq65u/DJ3A6BpP1CtG8R1YwAi7XFxPbChRq1bO5lWeZCd2O0z6NR4qToss1AdW
         kh4QPvw1B+unF7WZPuJAL4X2nKnJvS+h5CbHxNkiqmXIBrDp4D4mdUFJGuXdD6bTT53c
         vnlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619648; x=1797224448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QxjuBHW5cRqN17pZYarRFncS1vqVJ8iaOjyvyS2LMek=;
        b=0wfw9q8qKP12GzyQrYEkrzdFRRwnWfjySzIh5sokYh4kssNh/UAmRS53ho69UZTuxf
         X6TvYny9dvIaon4CrGjDW8qvuV/bhO0o4POYVgrMX8EJ6LMRqf4nqo6VnZFDRMwmnYTH
         mLmiPqaZ7MAZ9F3eYQdV/+Ph5FsFaRDOXkgK3hwJa7JSCMZkv1bUXU6yyqMoteaVRwF4
         fYxQ22R6fv2w2S8y5Alh6a6cz9YFmk1XIsvhPy1uXgxamg6I5IavGY3ad6cH422v6kg4
         NzVL6uj27fz2qKMd3fJFAJnkkxLKgDRc8v8LvMOFAFO9eHvvyhrN5ipTJohjtRRcw6bU
         LWbg==
X-Forwarded-Encrypted: i=1; AL+hErEihfQdCWL1Qx6LD4c3BCi50jvI7Z/Bcw2GoL94k4vsJUYxpiZ/uBF7Jr8gm6UrTFOEOnCo5aFsEVU=@lists.infradead.org
X-Gm-Message-State: APuU4Z8gMv2IQXeJHl7/TIhT2ep6xVbhDiW/ItEVkhRnHc6JjYd+5/PV
	/RXX4kdkb7rUMMKRCp8cI1LIqK+DnvJJWs5YMdgMdKJHirbiQZSFwjr4qFfuS7NIcbNZio+gt7O
	ACt/i2PGMjkV+6I2ry5lPKNMVbCFHSwgVbJMFPKbAIG3eQ19OOys6wbgEsuvN34F1mLnNsCl1JQ
	68
X-Gm-Gg: AZFdTZc8b2OD/ccaB3LBGFpIZM+EBAACnmwtOSJX4lcDqEAsJvHJrBkavKF0+cz9NWK
	U+kpk0iZ0ucvBGZr1mCSky+ZCYGU4CQECIC4nOax0aXyh9ON9nMFdvZ0JRlb5Zm2HAmgChXHYkG
	b5+ivxYjiEzMOIBk7Js5TUJnPgyyWADfZvG/DerIhXoZLDNLJOz4djUyn7/xWUlRW6/sK6CKp1K
	x1a3r+p6HKBtFyn3MgEPJ/fRUg2xLOtr/mSqqRuciNQyg4/fdAjBC3FZcIBMu/WL+hPmz4T0Q1w
	cvcOMbV9EGb5SsCSF8v2LHyUf2U2t5+a58WHBU2djcyYYPlCPaPIdRWK84BhaCm3fgBu5+zLiyM
	Wrmc2OHXK3iEn6ci+1Jno3C7n8wYsgVWC8xUUs6SMK/pySp943x427YzJk/MfLDxSxtJ7njZrvW
	heNmYV56oeP+B2Jq9To9d6v4PuNt/b
X-Received: by 2002:a05:6372:4584:b0:3e2:200b:dc24 with SMTP id adf61e73a8af0-41562f12b9bmr9074911637.90.1796619647577;
        Sun, 06 Dec 2026 21:00:47 -0800 (PST)
X-Received: by 2002:a05:6372:4584:b0:3e2:200b:dc24 with SMTP id adf61e73a8af0-41562f12b9bmr9074862637.90.1796619647100;
        Sun, 06 Dec 2026 21:00:47 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e1730sm4472712a12.23.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:24 +0100
Subject: [PATCH v2 7/8] arm64: dts: qcom: eliza: Add HDMI display with HDMI
 PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-7-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3332;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=IFZtLQLs5IB7h1w+V1APHiwq7KmE/OB3bEl3yPHbyF8=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1uTlcqdLfXeU4jTTbYWZRJvn3JQ5YWqevs8
 IHw08F15hWJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9bgAKCRDBN2bmhouD
 1wtwD/9mI4adxHqPhwp2i1frRfekVGC7QJgcaLlMG2eJIaFovKjrTMU0x9FoAOiRTRQMPVFXDAH
 HoQT0wai/+AGRnfeVTmKsG8vPMJXqzOESBAhYTd7NF/xwwGxJpHc7CZnzGQRU+g9s4gxwPRf+Py
 bezNn1FJROmkljMGp1U7gIktQGLrrldLOkpkjEe7m/2f00JG3tSv1laZXQJhMKGoNZ8116dfl4L
 470nUSohXyJhKMUnmBzPjOWmSrxQ30f3AlnxV6fd94E+/B+PhYYO/wOn3XCzCBWMisvJgXtKciP
 Cr4ZFJJhS3HQwSbcvYQFmiJy6U6tm9LnNFB3qcXxRga9cN1FoLTUp1Ezvah3ANN7eM8K40RBeAP
 QCFbmvg4k7v/atTM11fFAdrDCh5LFMMcUuGN0BoUUz7RfHNYGJUFedSIJQeIHSVffLEdXpKpkE8
 p9zP0AQQ0dV0YGAMhZz3fxAWtHobOqDM/yy2xBA+ApmE5VEUy/ngsQOk1Qg4kSFOdxh+kZDQ4C5
 F+YQqydyN5syDbuE95xUxFvSUxonydokLfGlRyEz3WOGeQH/b6ARTd50A1dErSTb0wLNxCCJWac
 LP9vpQEAtlNrxJHHoR7w3WcZrL/3cHyNBpVZiWUgMi3vLXATV4c/jW0EPWpD9/9Xru6nhq5EYhc
 YOadqVYtZ+oU9rg==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-ORIG-GUID: uJn_sEhyVvz-Ant2tUbTtPmN2XuSF82U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXyq8k8FSwTXKl
 Q7flGfrxpRqTUZ04uuoz/C25t6MFVSUI09WaF2B0K7A2g+2Yb23/j0zCWptBf0rNs+8WOd8vnNf
 7D1fr175tMTa/NCXLWONryNV0NPfjlU=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b163d80 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=BhlsTWrtbvULCAht3EwA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: uJn_sEhyVvz-Ant2tUbTtPmN2XuSF82U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX4iKCQ4SoOpaU
 qh3jTWvWtYaISkCnu1TRefx2APSAPSuJdE7anpjjzxlL2PNGmSuHdXP6V08KtjFptx5rJLsbHW9
 H4Hod93SnN8M8BmXXhkCRcq2Yk3ODHEmPtIldHyJJA7T6mmFhxQsf7BI3CbU4840AD5Z2Ma/tR0
 tQYNQlP366rya0LXWkY4l/K8KDBCp8hrZOU3GY7KOFRY+oqENUePkNvipMlSDswjP9MpJXF9wBT
 IrLvxgmw6g95ofy5XfX8kmjfA0vigFfQoBamhAPM2snhrh4C06/0Kra7wW3jZwzleDSmQxCb3gO
 DJ13yXo2iSMFx6wX3Z/kV8TTBOxUq6S4bjLUWMjmEvgF3jDKzsqwTBxdkEQUjkJ6WS19n8aX0MI
 hd/uEbkmLJMssqcDMfw9kG23hfYegyBRNGIcXKVKvDTCIOBjKppByFnGp0/M8/eK43DT0oihUyC
 DYA6xZTFiQizE54UIUQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_210049_139534_B052626B 
X-CRM114-Status: GOOD (  12.83  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add device nodes for HDMI (similar to previous one in MSM8998) and HDMI
PHY (new Synopsys-based block).

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 94 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 92 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..289212c01c01 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -3051,7 +3051,14 @@ dpu_intf0_out: endpoint {
 							remote-endpoint = <&mdss_dp0_in>;
 						};
 					};
-					/* TODO: HDMI */
+
+					port@3 {
+						reg = <3>;
+
+						dpu_intf4_out: endpoint {
+							remote-endpoint = <&mdss_hdmi_in>;
+						};
+					};
 				};
 
 				mdp_opp_table: opp-table {
@@ -3286,6 +3293,89 @@ mdss_dsi1_phy: phy@ae97000 {
 				status = "disabled";
 			};
 
+			mdss_hdmi: hdmi@aea0000 {
+				compatible = "qcom,eliza-hdmi-tx";
+				reg = <0x0 0x0aea0000 0x0 0x1000>,
+				      <0x0 0x0aee0000 0x0 0x1000>;
+				reg-names = "core_physical",
+					    "hdcp_physical";
+
+				interrupts-extended = <&mdss 8>;
+
+				clocks = <&dispcc DISP_CC_MDSS_HDMI_AHBM_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_APP_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_PCLK_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_INTF_CLK>,
+					 <&mdss_hdmi_phy>,
+					 <&dispcc DISP_CC_MDSS_HDMI_PCLK_CLK_SRC>;
+				clock-names = "iface",
+					      "core",
+					      "extp",
+					      "phy_iface",
+					      "pll",
+					      "pixel_src";
+
+				operating-points-v2 = <&mdss_hdmi_opp_table>;
+
+				phys = <&mdss_hdmi_phy>;
+				power-domains = <&rpmhpd RPMHPD_CX>;
+				#sound-dai-cells = <1>;
+
+				status = "disabled";
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@0 {
+						reg = <0>;
+
+						mdss_hdmi_in: endpoint {
+							remote-endpoint = <&dpu_intf4_out>;
+						};
+					};
+
+					port@1 {
+						reg = <1>;
+
+						mdss_hdmi_out: endpoint {
+						};
+					};
+				};
+
+				mdss_hdmi_opp_table: opp-table {
+					compatible = "operating-points-v2";
+
+					opp-150000000 {
+						opp-hz = /bits/ 64 <150000000>;
+						required-opps = <&rpmhpd_opp_low_svs_d1>;
+					};
+
+					opp-300000000 {
+						opp-hz = /bits/ 64 <300000000>;
+						required-opps = <&rpmhpd_opp_svs>;
+					};
+				};
+			};
+
+			mdss_hdmi_phy: phy@aea1000 {
+				compatible = "qcom,eliza-hdmi-phy";
+				reg = <0x0 0x0aea1000 0x0 0x1000>;
+
+				#clock-cells = <0>;
+				clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,
+					 <&tcsr TCSR_HDMI_CLKREF_EN>,
+					 <&bi_tcxo_div2>;
+				clock-names = "iface",
+					      "ref",
+					      "xo";
+
+				#phy-cells = <0>;
+				power-domains = <&rpmhpd RPMHPD_CX>;
+
+				status = "disabled";
+			};
+
 			mdss_dp0: displayport-controller@af54000 {
 				compatible = "qcom,eliza-dp", "qcom,sm8650-dp";
 				reg = <0x0 0x0af54000 0x0 0x200>,
@@ -3486,7 +3576,7 @@ dispcc: clock-controller@af00000 {
 				 <0>,
 				 <0>, /* dp3 */
 				 <0>,
-				 <0>; /* HDMI phy */
+				 <&mdss_hdmi_phy>; /* HDMI phy */
 
 			power-domains = <&rpmhpd RPMHPD_MX>;
 			required-opps = <&rpmhpd_opp_low_svs>;

-- 
2.53.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
