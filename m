Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1097E606A6B1
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 14:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fu8/BGoM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OP9/oPMt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WiP6u761
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MtP+EcIayoxV2dc2Dy7ZAHU/lseAcNXbR4FlXF2Aqks=; b=fu8/BGoMQCv2HqlSF19F/XXh3v
	Wc/XRqKYe2keLodXdND8AKWgJ9F1lzH7fZcTh7LzBz0D00G8fSjTDWyGWwA8c3xMceVX2WEvgpw18
	JYp8yuVDBqlFd12Blg4UC+6gniN8dn/ok77EisLKJB7lfaC2UKrFUNUqK7Y2pwO5r8WAz5UaoBLk9
	eAaN3WXHCav937P+7K8Igaf+QnslD7yFHbYrjzDx77cUcMw9PSK9UbiUD97c2fyBl+3lPq0BXxeYU
	fBrRM3gTSk0zVibZj63hkuWVRGoWoAwa2P9ZvA5+oxvd5mY3pW6wzbLP/4NtY/hPJRmkTBug4gPhL
	JV8KkAyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdzc-00000008FNh-3A5y;
	Mon, 21 Dec 2026 14:04:00 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdzZ-00000008FL7-0cuY
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 14:03:58 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV33J3247341
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 14:03:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WOxFqRMz0sFYAZAO1kmfsAXJmGnXUOqR6pX5jjT7gsE=; b=OP9/oPMtN2rdeO+1
	/wEU8ars7xC4xOlkh/0cKJkf7zEupGOhdzm8+r9N3cPUYmrX1vUnqu8IsBGd5XiP
	XdirZQbq5yQQWtJn5excDw0U0NqqBWezc0rEHo2Iud2XGvROMWR0oUwJMDJQqVaQ
	JljkjfJKlGneCAqWLZN5u/fcM9KmEj2QIEM/JEe2E0Fi1HMVbaQNXipLFjJetK1E
	gLubzlUIyi/94tCq4tGcyxJVkOcxMLqTXA3rkqf/oFCfebHONGeFkOaHNZp1dpde
	7ASupFp4ghlwPDyQxyU5TI/3fRY4j+/phMPgV2Hxlbvg8qXF2ENmM4c2aDblit2p
	dASN6g==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy189fst-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 14:03:56 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1c8e5862aso906389e0c.3
        for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 06:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861835; x=1798466635; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WOxFqRMz0sFYAZAO1kmfsAXJmGnXUOqR6pX5jjT7gsE=;
        b=WiP6u761o0jfa0vH5OV8tnjnVltR9wRe6T7mKeK0PjkpVwCGZjGLJqC1QMCNcPnwYr
         oDOa3PrBl1tfQAJkuFp52sRRDJKPW9gi+hL+SA9NuShGl1qQfSJAdqUK6ULIUjCHdmVd
         r6GJ+S0jGWq3r2GL94S8zTIHz1NRsN7LgTplrBcZD11oGJyaYp5s3QWG2fv5XHymfKuX
         zDFVfvWsM+XLYfPLrxKysXstDd97fhz0rUVwbGHTLFiqRSLCGtZGkc0qB34Vb0SIg8o+
         qxNZS3h9zk4LyBIoyEw3Ix2LreI9rIkWlCMkimb78KvOwdFvNIg44yreKGpQdxEvhYDC
         qyeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861835; x=1798466635;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WOxFqRMz0sFYAZAO1kmfsAXJmGnXUOqR6pX5jjT7gsE=;
        b=xCUPhiK67prCBpOuBKFx4NxZ38iYj6v0uMfHbmxANq7CeIqcNPCKJLen1iEG4LlO91
         sZWWSC/JedI8xgV1bOd0LmQgYpU6DM+A3/R1JgcAafZx7IjuvH1M4G6N/I5YU/7zERyQ
         gNkFnbwNa6dQ3cxVAz4wYFHREvhbJ1ChSt51i0IpGnLXRG8wYTNvzLVVWusCoIjiIpGs
         fn61hMIcTxyKou5ucAwjugr5ukoaR64t2I9X2cYrhhbGew90ksFFwEO2aliz0Ye8fJ/E
         yAbiY4stU3j6MOxoScTQyMlg/be+ZssmD/zz9Cx2HMTJMlqrrj2jMoS3P5jHcSbQ7WMv
         Puig==
X-Forwarded-Encrypted: i=1; AL+hErGAgISLfP/RkDPo2sgGh1eYyCC/zT8fa0MyhrY7tOKT5FxNGJYYsXCAUEL6D9xI+gswIzkrN4+QzmM=@lists.infradead.org
X-Gm-Message-State: AB4q+uHMaJgbX+x1VgazC8M8JIzByBTuNCuw0uYqRYNaM9K8lKP1QLOF
	elPC7zguGHfduWRmvaGREafuMn3V6xv5qH62H3U3QiBnFPvrpyD4zQ1cyDxltpD0unV7o+oXHWZ
	cX4HCkbJnEVUgukzgQWMaRuRGyDulHcgWo0xXXuMcNR9wlpzvFgGkV+jCke5DF3rVS7ah
X-Gm-Gg: AZFdTZcFxXmUvndrRcgNOlrSo8Fx1ZGDnhR/ns7uJS+us4hZUAWPJbshUBNRsPJkrgj
	ffIInT+O4iC0lNJRT+fxyWYOPUHOihZBu2hcz01Idoyb5liRqQqFepf0EPEXnz/qQ/RXRPlizwL
	3bgmOWVU+jLI978ZB7fFPjTXUj+CJhRzgM/FeQVLuR1X+kjA51EwANdKLdTQ79Ht60Jkuj/MtLi
	W0bwZUOwBjpyZ3SURgufK/RmUSl3K0IEfRAmgVCcoqs/nT9ng/PbQgl86xw4n+b2E6b2eAYfHPv
	LOrn9ia0/98hDvLJFKhjeYDZaGSFYMKnKGY40nAV0cE06ztFZX4vtiDdJ9IGNHUp0UFbwHnZLNo
	mcbGsgCxRie26Jc0UYFZ1DeQwPDUQFMiAA5LZw2LOycE26k1YDUVA/wVqhpytc9I9HJcGx4sA/x
	pVt2GFmQ==
X-Received: by 2002:a05:6122:4f93:b0:5f0:4c5c:7608 with SMTP id 71dfb90a1353d-5f1d8988de0mr1923399e0c.21.1797861835394;
        Mon, 21 Dec 2026 06:03:55 -0800 (PST)
X-Received: by 2002:a05:6122:4f93:b0:5f0:4c5c:7608 with SMTP id 71dfb90a1353d-5f1d8988de0mr1923342e0c.21.1797861834773;
        Mon, 21 Dec 2026 06:03:54 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6386e5sm174951466b.66.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:33 +0100
Subject: [PATCH v3 8/9] arm64: dts: qcom: eliza: Add HDMI display with HDMI
 PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-8-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3453;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=QV6c4D6ZtuGnH+LZXvdPu9W1NG936v5D0ssM8BgW4+Q=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHEOueXl61riOYv66+kVMyko2E1UXJKknROr
 GVVUinb1GOJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxxAAKCRDBN2bmhouD
 17AbD/9ikTorHuWB2zLuaPr6uIwFWd6YkDQ02OVs9VaquFIqQFb10aLa7vvnRbYwN7GVvAGzinf
 P3b1Pit+uGPMQL8aJRukaKWM3aqK3e8xViaU47q4fIsh4vJmm08m8FRyQzUzBdclB1jQDikWoUk
 dZps0/UvLtbibGGAtqbqIemgAXey0slh+ZbcHitNTrVgMzYnWwQqprkIwJzqRmzTT8zHGJopLLY
 Lh14hPv3ocpEbPznTaCsT4zOkrVV1jvWMAhO9igu6HclB9Q23kRUc2JERzmooutB8nWIg9fSlAh
 YsgPFe3goUENSQRs4Q2riYTU6RQMCrUh7pw2Y4av4Agq0DXS3VOC36vf7FAGsiMZ/kZqI5TlVsf
 Yjsy5EjrkAYyJG8EH4Tzsf8nqvEyHg8uZw0qxaQJshfsKY3tZf2yCaDFjaqY3B91MehOtP2D7hU
 8Mg4wCHr8PW/JHHzoQ5MHcPQLqR2oxiS+Jd9eyo7mNoF2lTCqBzPXIwyfIwW0b4/Q8o5k30svLg
 /nGP5VVUU2LSiv4lVZ+Mv+zLDKmVGcYJbC8BHIKZDGD5umNjl1cCZ8V/j7oSBdDuIAZPsZpxFGH
 2UQU6GeCBqseVxZFpSKzFUEXQy0d/cICFVQ4iTz0Z2GTii+Ht2hQViH/fAp6fMXY+WNIub21yUU
 xuPylfCgV4wOV0g==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: 0TiizD4Ar22UZnWlZmgUSpYCiQ8g5PrP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX1nc4vG3d0x/0
 NIcEFPxjptt0fvj0kWRCTrwvrx4+S3ZY599s6rSFQrc2s/48r1/LhKnne2owouKZ5RgWEATbi5k
 ENPVk3aMFVB0KO222EcmTT4+vVdcmqU=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b2931cc cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=BhlsTWrtbvULCAht3EwA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: 0TiizD4Ar22UZnWlZmgUSpYCiQ8g5PrP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX3YihPp5ob8rV
 fm2LWZrEILNxq+fNJATNbGNOm/mf3avapoancCNi2CHqYDDO29KSPDBEW/Vhj/CIMkl4jPUQmS6
 Ka0+Ml6CkmztB0xU1XsUvWjOEi6imTjPJaocMpsuPBLX1EXMhniBaxljc4o4Cf8hcY0tNqAMenb
 LpHpARPvelJgXUldcVip1tJ+2pmv5cMUOWASuMo/LEcCi8VBrXI+bkEIy7tQoHcM7ITwi1Xv6Lk
 BmvhLgUlYen9hEqeN04DuTiwPAxwGxCrd1ZheI3EcB6mV7lhXy7x8Gv4DQQNv6uKvzNogWAYGR9
 oPcIAA9XsV0ZYSHkNp2j0UjwikYoOUIi2BFYb1aLpUrJKDjGFUhdIpDi1ylo4bFzL8UjPNjPVYB
 Gf7TF2lTrG7NfIE3M9OrsASwxDXIX8NXgzdZKTPD/Qn0waUxoiBJL4hDhw386gudkk1U5NbOYp+
 hoFKeE7unMz+ckurdjg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_060357_204740_868073DC 
X-CRM114-Status: GOOD (  12.87  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add device nodes for HDMI (similar to previous one in MSM8998) and HDMI
PHY (new Synopsys-based block).

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 99 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 97 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..7e3687fb6a14 100644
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
+						dpu_intf11_out: endpoint {
+							remote-endpoint = <&mdss_hdmi_in>;
+						};
+					};
 				};
 
 				mdp_opp_table: opp-table {
@@ -3286,6 +3293,94 @@ mdss_dsi1_phy: phy@ae97000 {
 				status = "disabled";
 			};
 
+			mdss_hdmi: hdmi@aea0000 {
+				compatible = "qcom,eliza-hdmi-tx";
+				reg = <0x0 0x0aea0000 0x0 0x1000>,
+				      <0x0 0x0aee0000 0x0 0x1000>;
+				reg-names = "core_physical",
+					    "hdcp_physical";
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
+				interrupts-extended = <&mdss 8>;
+
+				operating-points-v2 = <&mdss_hdmi_opp_table>;
+
+				phys = <&mdss_hdmi_phy>;
+				power-domains = <&rpmhpd RPMHPD_CX>;
+				#sound-dai-cells = <1>;
+
+				status = "disabled";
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
+
+					opp-600000000 {
+						opp-hz = /bits/ 64 <600000000>;
+						required-opps = <&rpmhpd_opp_nom>;
+					};
+				};
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@0 {
+						reg = <0>;
+
+						mdss_hdmi_in: endpoint {
+							remote-endpoint = <&dpu_intf11_out>;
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
+			};
+
+			mdss_hdmi_phy: phy@aea1000 {
+				compatible = "qcom,eliza-hdmi-phy";
+				reg = <0x0 0x0aea1000 0x0 0x1000>;
+
+				clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,
+					 <&tcsr TCSR_HDMI_CLKREF_EN>,
+					 <&bi_tcxo_div2>;
+				clock-names = "iface",
+					      "ref",
+					      "xo";
+
+				#clock-cells = <0>;
+				#phy-cells = <0>;
+				power-domains = <&rpmhpd RPMHPD_CX>;
+
+				status = "disabled";
+			};
+
 			mdss_dp0: displayport-controller@af54000 {
 				compatible = "qcom,eliza-dp", "qcom,sm8650-dp";
 				reg = <0x0 0x0af54000 0x0 0x200>,
@@ -3486,7 +3581,7 @@ dispcc: clock-controller@af00000 {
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
