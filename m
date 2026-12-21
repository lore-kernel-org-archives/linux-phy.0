Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BEC160A2615
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 14:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B9LB33G/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fLo5y4+b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VMuOjifj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iaUGsVnWiXmFiLgTH7vR0hb4Fax3WFXQZjLm/dCLVZs=; b=B9LB33G/vNLRS4N63pTaaABIfo
	rS3oryEyWQhgAeJ6vExLZncC5E7T4rboPapLXQwRIBk04W0cvDpI2ECQlIyNbl0tmx48oarpPw6XZ
	zM1jny/Y7DStzhTMdiR3LEvoG2UjYLGy43Ozpc081zQqRCBBsuj8CKyvVNm20nx5Hwu/Yg28VCLkz
	vcvG+/VTvwr5gncXI5ZEqlgtHanp1pq57swQeTJrv4V5yUUBTXfa4c2rVJwut4PIfPkGTeZLKTjt+
	9TvsMrUnppbHmub/4xh8ejxk94lRPFRd7UXV4L0USodVjImDVJpDw3GCQ7CWEiyU2+/75PqgLmPVH
	Gjd05nag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdzZ-00000008FLY-3VFb;
	Mon, 21 Dec 2026 14:03:57 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdzW-00000008FJc-3FZm
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 14:03:55 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVFS51289425
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 14:03:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PrmshggeRGyM9i9uI+26Ay6+HfIa6P18gFmOgUUHagc=; b=fLo5y4+b4OTMvEcR
	2Ef6t0yCdW1SQPAxf5KXKW6zzktoRkejCezMvvtN4ANsyPG/dEqII/oIzRdh5mM4
	0cYp6+EON9SBpzQ4dsqAXpu8yp0CwzbLpMV8HDxhwz0zwaD+WC4bMYan5vZ81jKh
	Y+7y4N6V7PYMxJYiOyMLfjgM8qRO01YgLBOsLyMyM6I8SQ4jT9ecwe3TWiS+r0pY
	F+TYJwoy27zHu19OVcaQXoWS5EB2WMAPOz+/3nTthf+xzHcqf5SIb9C9qfyYGevy
	iIME8kaurigEEEHRwbtt2VqYXRR8izFhI4cj2k2dhsftr7qrXpK8syX7SQ1Oa/vE
	uYvo5Q==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx91p9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 14:03:54 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e09f506e8so356980241.2
        for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 06:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861833; x=1798466633; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PrmshggeRGyM9i9uI+26Ay6+HfIa6P18gFmOgUUHagc=;
        b=VMuOjifj2wG610L3I1WRZA22pM9Q4kn5+pLp3bo/Tn+UrIRB44TKGrpwVhCzjGomEh
         Pku9raEdd2jUsgRMjoCDJSpd/mmB4wRwtLoL9kaINDwkbSGVtvaBENEgz4C/SL53kQQr
         pwCbrxtkLudesXEJx+rAk75bAG0+ab8q6bJRIjgQnGQaUcyyX7cEGFO/Jg0pofftNJ3U
         RnFCxoOGx1t2r9ehuq3Fg1dET/8NgVcql1977OpS9SdSwlMx8KJqRrqJPzapGVUBaFPz
         /X9q1w6Cmi6pyBl01DnbpnibBrV3CjldB+Ulb+CfPBqCLIwd3PT28/cNZ6m3jE9DgBEA
         n7xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861833; x=1798466633;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PrmshggeRGyM9i9uI+26Ay6+HfIa6P18gFmOgUUHagc=;
        b=LYvxhiyMoVLDcXjrAjci3E01r9hw4uiwaevBgqcofyqMEJhCqod1Tkh54E0NQeqOqW
         i3+cJG4S4El46+yZHch4S0e1f5gRlWeDrB6NeycpTldiXjiwPCxGeIyNUb+THL0Qxjdf
         W96wb1N42kcy//Bw9PYsrmzsBpYuYAm5BYTuBILkq6y+9fWmPlVPSkDgJ4xq6DxTaFmC
         +CJsNyHCgQz/d/9TGrMqUoc7uKQMF1L5agWoJET/qnuxcCSIVWzs7PTP7eRZ8uCZYeAy
         NhqKqQH5teeMK8CxYmT3b6n9x6hCl5Cvh1E0ijwf8/Ktv7GEoM6Slq5lZsO05cXFHBv+
         vifw==
X-Forwarded-Encrypted: i=1; AL+hErHa6RHX5DdqZVjn0EnFqsQp1Ir/iqA8bIg6m5w5V0UJnOJrcrGwmzGhPTaIQrtwu0MeH4Gx0qo3FY0=@lists.infradead.org
X-Gm-Message-State: AB4q+uHNbSsEOQTlJ2Yn6yX8gIOxlZrfz+nHHFrFN5xkfdhtLNyit1du
	NKBLm20ncm6G0nXjZHhVU3KJsEj4FExe99uNV5T+qRYbwtkz5/pz162jHkeWcY7hOdxu7p8AEzY
	ATfwQLdCTbWMm1lP/+ojordtVjlD632i6zP0ICXKEWeRC65DnBg3SaVvgP9Dl87NBukqS
X-Gm-Gg: AZFdTZfU3oehWUE5qWLRx8g7mybr4MbuL7Z6nH7NDSvAKuaSxnsfckDC9rs/h3Yf8IS
	AJO0CqwpqkD8zTnywWhkzyiAv84ATy8aBzyQOUQdP5NVTNpjy3qokiBJURTh2vvqJvlL10sGzOd
	kmT3o1zlpD1sby/+dB4eVaXklOVt8paBaRl3Utrtp4k3+OeTOxTWZ8NBxKG2LXpRintAfsMUVUd
	3+nvZcwrENXTBpGrSVUC4a5pr4uW9MQkpIzCk/zI6nTX+mvU+lGs19xMIAzWhpxmbq/CDW1pKRQ
	PDGytJ86ICf2imVf3nPGPIMCCCAStjXKKo9t7CquFlADXwm7AtqEXu3NVzreuraWDnl+aAI5Yn8
	fGlPJQ3o/XDf/66sf+6gFLFzHXUG9QVWi9kRWrNbRwt1zr5WdKF4xG4cTMxEuIA0hb+UemF+QVH
	HOjvb2yA==
X-Received: by 2002:a05:6102:2c0d:b0:7da:dbbb:2e3a with SMTP id ada2fe7eead31-7dd908759bcmr1561817137.17.1797861832708;
        Mon, 21 Dec 2026 06:03:52 -0800 (PST)
X-Received: by 2002:a05:6102:2c0d:b0:7da:dbbb:2e3a with SMTP id ada2fe7eead31-7dd908759bcmr1561707137.17.1797861831919;
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cef93c5de6sm1517356a12.29.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:31 +0100
Subject: [PATCH v3 6/9] drm/msm/hdmi: Add HDMI for Eliza SoC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-6-cc003c7f5175@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9811;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=h+FS0ol4NeCNy72tYla05z2dy0/kruj5UTMXstfozHg=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHCP0j4nLHNzBUDmHaOsBmhQnfTdwSmNMhAV
 rmfeiylcSSJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxwgAKCRDBN2bmhouD
 15bDEACYHfKLBef1IATi1nryO7VGuCRefnBNAqAhU/nThL6j4aoLckxXldrMcVb3ObKDkY+IPDn
 la4qkXEg/inyHnYvp6SN8khKMm5Jsb2vF3Kl2/1Bqn1CWSYgk85/My3eRp7Auo49rGyAhDQG4+t
 /dftwquCi5lBqtsr3pgGCFFLGpOlSlZI74JCTljawQSGC3VXVntqHzAHnyrGzqlFMiqNWSHdmYd
 /yh1/MsnUk3TnxSpbWnBisUwQhcgQdg6R/jPmjGX1SFvgC2TMvu6Nab/hdecEBYZO0AT1TOfhJL
 jshAzOL0oDWDadtBbA57kvbZNbcicVpznMR9vBcTxSNw1YFmm/QH2R0Ba2vOsHNMYQiDltXhMHS
 GM4yAzpS5QenDQGCJzAAIJiyeHAjb0iJ7vFl2ieXy6h2MFjo8kMDEauaiygRZTEMng0W99cO9RJ
 84YEyV2EPL+hRRJwcYcAIHzTaOfoAKgJia7W6qyyy7G87vrBnUC/qKJnLVQbxS8m0sdiNo8Uu3s
 QtkmDOYW838mePc1acw7FIRnWnHdyzAIuPWpyUpwyx46mpTuveoY9v1uIeEPJusi/aBpo+HxbWB
 ZEeB2IzfXLgpZhfBE6NraudRVIB6XIHSbXcEYNu7GYS7G+g+lVwKSUe3u/QsbSkc9Bm3NPx+P6n
 EQu60xiDhqxPMqg==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX+4xPDTHf4gVb
 qKzTvRFhmpPSi0RZ4WKj2Ry5OXZIxyO7Uoh8tyFfjuVjwOPTk/22fMICI1U6j6Jt9qj69LhGcOa
 2QZHym7PDAk95IlyfQhKyRnn3cSZEsE=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b2931ca cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=BtJ9Z53942rY7a-GNPMA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: Sowq2GBsrVcdwx5qeg7N7LZchzedvvLG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX0vZrTjTLIIkQ
 AI6+95ar6OOvCnIhrvAaAl26W01ANZXNDvF9nboh+ZUfj/uTmnr2Jcdtb17J2M5ZCd1xiaoQ8t6
 gsXlnFz89tZS/v+VHlSeGyT0oTaCBzWbx4JB8Vxt368G7KoEPrEZ8e/1N7+/QF2h9S12DsGAEi+
 pRjLZTnqEhWBEMKyswVoAdYpbTU5+xrrtesZIfZJgutOKx6mD0iICqm7534GoYBPGWMLaoGy+bs
 fY727qFnnYNSgO8kIIBwSFbTNvhQrGWunExHwWryxw235R37cNiuxGH9zTrKjXSs/wb1wjVyQbX
 wGJ1d9BGtjNmKDWRtkdV3SJG3KYJbbfDxlz3aj6ShDd5NWvxSgsOYkYVLBg6n9/Wu4UsVQ01TQB
 ZT5rYpUic1MgX+YFh7uebOupH7p30QLXxhxuius5WTiyb3SRsVTnP01ZxoZeaeI44DxEQfEC4mw
 Qr+q7PEeDG5TZuRivyA==
X-Proofpoint-ORIG-GUID: Sowq2GBsrVcdwx5qeg7N7LZchzedvvLG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_060354_826424_3CCD1F13 
X-CRM114-Status: GOOD (  20.23  )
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

Qualcomm Eliza SoC with DPU v12.4 comes with HDMI on INTF_11 with
additional INTR registers.  The device clocks look different comparing
to last variant of HDMI from MSM8998 and it is the first case of using
OPP table.  Note that TMDS clock rounding might not produce exact TMDS
rate.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h |  8 ++
 drivers/gpu/drm/msm/hdmi/hdmi.c                    | 32 ++++++++
 drivers/gpu/drm/msm/hdmi/hdmi.h                    |  3 +
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c             | 92 +++++++++++++++++++---
 drivers/gpu/drm/msm/hdmi/hdmi_phy.c                |  1 +
 drivers/gpu/drm/msm/msm_drv.h                      |  5 ++
 6 files changed, 132 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h
index b93d32888972..c95cf4e38c12 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h
@@ -294,6 +294,14 @@ static const struct dpu_intf_cfg eliza_intf[] = {
 		.prog_fetch_lines_worst_case = 24,
 		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 30),
 		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 31),
+	}, {
+		.name = "intf_11", .id = INTF_11,
+		.base = 0x3f000, .len = 0x4bc,
+		.type = INTF_HDMI,
+		.controller_id = MSM_HDMI_CONTROLLER_0,
+		.prog_fetch_lines_worst_case = 24,
+		.intr_underrun = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 14),
+		.intr_vsync = DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 15),
 	}
 };
 
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
index 45815d59189b..51d7a08e6c8e 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
@@ -234,6 +234,16 @@ static const struct hdmi_platform_config hdmi_tx_8974_config = {
 	.pwr_clk_cnt = ARRAY_SIZE(pwr_clk_names_8x74),
 };
 
+static const char * const pwr_reg_names_eliza[] = {"core-vdda", "core-vcc", "vddio"};
+static const char * const pwr_clk_names_eliza[] = {"iface", "core"};
+
+static const struct hdmi_platform_config hdmi_tx_eliza_config = {
+	.pwr_reg_names = pwr_reg_names_eliza,
+	.pwr_reg_cnt = ARRAY_SIZE(pwr_reg_names_eliza),
+	.pwr_clk_names = pwr_clk_names_eliza,
+	.pwr_clk_cnt = ARRAY_SIZE(pwr_clk_names_eliza),
+};
+
 static int msm_hdmi_bind(struct device *dev, struct device *master, void *data)
 {
 	struct msm_drm_private *priv = msm_drm_get_priv(master);
@@ -358,6 +368,27 @@ static int msm_hdmi_dev_probe(struct platform_device *pdev)
 		goto err_put_bridge;
 	}
 
+	hdmi->phy_iface_clk = devm_clk_get_optional(dev, "phy_iface");
+	if (IS_ERR(hdmi->phy_iface_clk)) {
+		ret = dev_err_probe(dev, PTR_ERR(hdmi->phy_iface_clk),
+				    "failed to get phy iface clock\n");
+		goto err_put_bridge;
+	}
+
+	hdmi->pixel_src_clk = devm_clk_get_optional(dev, "pixel_src");
+	if (IS_ERR(hdmi->pixel_src_clk)) {
+		ret = dev_err_probe(dev, PTR_ERR(hdmi->pixel_src_clk),
+				    "failed to get pixel src clock\n");
+		goto err_put_bridge;
+	}
+
+	hdmi->pll_clk = devm_clk_get_optional(dev, "pll");
+	if (IS_ERR(hdmi->pll_clk)) {
+		ret = dev_err_probe(dev, PTR_ERR(hdmi->pll_clk),
+				    "failed to get pll clock\n");
+		goto err_put_bridge;
+	}
+
 	hdmi->hpd_gpiod = devm_gpiod_get_optional(dev, "hpd", GPIOD_IN);
 	/* This will catch e.g. -EPROBE_DEFER */
 	if (IS_ERR(hdmi->hpd_gpiod)) {
@@ -460,6 +491,7 @@ static int msm_hdmi_runtime_resume(struct device *dev)
 static DEFINE_RUNTIME_DEV_PM_OPS(msm_hdmi_pm_ops, msm_hdmi_runtime_suspend, msm_hdmi_runtime_resume, NULL);
 
 static const struct of_device_id msm_hdmi_dt_match[] = {
+	{ .compatible = "qcom,eliza-hdmi-tx", .data = &hdmi_tx_eliza_config },
 	{ .compatible = "qcom,hdmi-tx-8998", .data = &hdmi_tx_8974_config },
 	{ .compatible = "qcom,hdmi-tx-8996", .data = &hdmi_tx_8974_config },
 	{ .compatible = "qcom,hdmi-tx-8994", .data = &hdmi_tx_8974_config },
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.h b/drivers/gpu/drm/msm/hdmi/hdmi.h
index 306b988bca72..95348eb21256 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.h
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.h
@@ -52,6 +52,9 @@ struct hdmi {
 	struct regulator_bulk_data *pwr_regs;
 	struct clk_bulk_data *pwr_clks;
 	struct clk *extp_clk;
+	struct clk *phy_iface_clk;
+	struct clk *pixel_src_clk;
+	struct clk *pll_clk;
 
 	struct gpio_desc *hpd_gpiod;
 
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
index ac60afdad2e2..ee944b0b2ed8 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ -14,6 +14,18 @@
 #include "msm_kms.h"
 #include "hdmi.h"
 
+static void msm_hdmi_clk_reparent(struct hdmi *hdmi)
+{
+	int ret;
+
+	if (hdmi->pixel_src_clk && hdmi->pll_clk) {
+		ret = clk_set_parent(hdmi->pixel_src_clk, hdmi->pll_clk);
+		if (ret)
+			DRM_DEV_ERROR(hdmi->dev->dev, "failed to set reparent pixel src clock rate: %d\n",
+				      ret);
+	}
+}
+
 static int msm_hdmi_power_on(struct drm_bridge *bridge)
 {
 	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
@@ -29,7 +41,13 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
 	struct hdmi *hdmi = hdmi_bridge->hdmi;
 	int ret;
 
+	msm_hdmi_clk_reparent(hdmi);
 	if (hdmi->extp_clk) {
+		/*
+		 * Set rate to hdmi->pixclock: PCLK_CLK_SRC and PCLK_CLK
+		 * Set rate to hdmi->pixclock/2: INTF_CLK and PCLK_DIV_CLK_SRC
+		 * Set rate to hdmi->pixclock: HDMI PHY PLL
+		 */
 		DBG("pixclock: %lu", hdmi->pixclock);
 
 		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
@@ -38,15 +56,29 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
 			return ret;
 		}
 
+		ret = clk_set_rate(hdmi->pixel_src_clk, hdmi->pixclock);
+		if (ret) {
+			DRM_DEV_ERROR(dev->dev, "failed to set pixel src clk rate: %d\n", ret);
+			goto err_pm_opp;
+		}
+
 		ret = clk_prepare_enable(hdmi->extp_clk);
 		if (ret) {
 			DRM_DEV_ERROR(dev->dev, "failed to enable extp clk: %d\n", ret);
 			goto err_pm_opp;
 		}
+
+		ret = clk_prepare_enable(hdmi->phy_iface_clk);
+		if (ret) {
+			DRM_DEV_ERROR(dev->dev, "failed to enable phy iface clk: %d\n", ret);
+			goto err_clk_unprepare;
+		}
 	}
 
 	return 0;
 
+err_clk_unprepare:
+	clk_disable_unprepare(hdmi->extp_clk);
 err_pm_opp:
 	dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
 
@@ -72,6 +104,7 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
 	struct hdmi *hdmi = hdmi_bridge->hdmi;
 
 	if (hdmi->extp_clk) {
+		clk_disable_unprepare(hdmi->phy_iface_clk);
 		clk_disable_unprepare(hdmi->extp_clk);
 		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
 	}
@@ -467,21 +500,62 @@ static enum drm_mode_status msm_hdmi_bridge_tmds_char_rate_valid(const struct dr
 	 * mdp4/dtv stuff where pixel clk is assigned to mdp/encoder
 	 * instead):
 	 */
-	if (kms->funcs->round_pixclk)
+	if (kms->funcs->round_pixclk) {
 		actual = kms->funcs->round_pixclk(kms,
 						  tmds_rate,
 						  hdmi_bridge->hdmi->encoder);
-	else if (hdmi->extp_clk)
-		actual = clk_round_rate(hdmi->extp_clk, tmds_rate);
-	else
-		actual = tmds_rate;
+		DBG("requested=%lld, actual=%ld", tmds_rate, actual);
 
-	DBG("requested=%lld, actual=%ld", tmds_rate, actual);
+		if (actual != tmds_rate)
+			return MODE_CLOCK_RANGE;
+		return MODE_OK;
+	} else if (dev_pm_opp_get_opp_count(&hdmi->pdev->dev) <= 0) {
+		if (hdmi->extp_clk)
+			actual = clk_round_rate(hdmi->extp_clk, tmds_rate);
+		else
+			actual = tmds_rate;
+
+		if (actual != tmds_rate)
+			return MODE_CLOCK_RANGE;
+		return MODE_OK;
+	} else {
+		struct dev_pm_opp *opp;
+		unsigned long pclk_rate = tmds_rate;
+
+		if (mode->clock > 600000)
+			return MODE_CLOCK_HIGH;
+
+		opp = dev_pm_opp_find_freq_ceil(&hdmi->pdev->dev, &pclk_rate);
+		if (!IS_ERR(opp)) {
+			dev_pm_opp_put(opp);
+		} else if (PTR_ERR(opp) == -ERANGE) {
+			/*
+			 * An empty table is created by devm_pm_opp_set_clkname() even
+			 * if there is none. Thus find_freq_ceil will still return
+			 * -ERANGE in such case.
+			 */
+			return MODE_CLOCK_RANGE;
+		} else {
+			return MODE_ERROR;
+		}
+
+		/*
+		 * Don't round rate when pixclock is not properly parented or
+		 * PHY block is off, because it would return useless rate.
+		 */
+		scoped_guard(mutex, &hdmi->state_mutex) {
+			if (hdmi->power_on && hdmi->extp_clk)
+				actual = clk_round_rate(hdmi->extp_clk, tmds_rate);
+			else
+				actual = tmds_rate;
+		}
+
+		/* 174499999 Hz for 174500000 Hz is fine */
+		if ((actual >= tmds_rate - 1) && (actual <= tmds_rate + 1))
+			return MODE_OK;
 
-	if (actual != tmds_rate)
 		return MODE_CLOCK_RANGE;
-
-	return 0;
+	}
 }
 
 static const struct drm_bridge_funcs msm_hdmi_bridge_funcs = {
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
index 9a91151d7e4e..416df0c11f0b 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
@@ -191,6 +191,7 @@ static int msm_hdmi_phy_probe(struct platform_device *pdev)
 		return ret;
 
 	pm_runtime_enable(&pdev->dev);
+	platform_set_drvdata(pdev, phy);
 
 	ret = msm_hdmi_phy_resource_enable(phy);
 	if (ret)
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 3357c32ffd21..63707e6bb90e 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -67,6 +67,11 @@ enum msm_dsi_controller {
 	MSM_DSI_CONTROLLER_COUNT,
 };
 
+enum msm_hdmi_controller {
+	MSM_HDMI_CONTROLLER_0,
+	MSM_HDMI_CONTROLLER_COUNT,
+};
+
 #define MSM_GPU_MAX_RINGS 4
 
 struct msm_drm_private {

-- 
2.53.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
