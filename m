Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3FF0606A31D
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 05:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uDKYx3q7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e2V2LbLB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=El/IHVdD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rXjv6BZiyODyfWrjX5q8CeyRaSfMGeB0RSDSFgwAMXk=; b=uDKYx3q7URHB1VNL5fTR4MYDFz
	dkFnsKcvWIp/cD7Y+Hk7bQpKVRPib79V0tIK7gHFHykn9SVe+CQOK4Gj23aE4WHmw+LzNNmMUeks5
	JAZB1/nY7gkAUPRO6ONloEQ8KIU+qCz03f8KPzjQyEhXMGoZMePqzsJ5+Iq1s7ieDrX0WkZvncGIO
	dL9ZZPRI+r/h8PmBAXz0L6nebfTjM5wmT60xO+EP5WOgkL+tPlo7DsaE/6XHNrZBp9y9Z9w7cAcrR
	G/fnSlLk/AMEeEs/MF2xv3Q+rX/cSXAeCgxrnKUO9XspqqeVc9K6Z/lIulTT/3ui/LlawwMPkNcxV
	Wg8e2Yxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQqg-00000004dUN-2SO2;
	Mon, 07 Dec 2026 05:01:14 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQq7-00000004dMy-3LQJ
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 05:00:56 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746KPl546596
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 05:00:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WfKFVOVi2O1ed4Ch5rzQr4O9YwEpp9y1kmpExF0X+ZY=; b=e2V2LbLBsVrs4v7B
	oUoj+lJM9onxznbWKZG8SrmzRzBsVKTKkyBHDDyxY1QfsNK0x1oAndGg6cixI4FS
	A6nqwKhJWsicM0Ujatobmuo144D0tjzbteZiviaI7o7nUAKnLY1YtZ4hN4yuTEBb
	FghLTlpNbJw27wp7Y8UGwHqBpp5pIHt/8DVa4kZiQBbO5TYEwM2DyX1EY0Kdvd++
	IqM1NyvQdQoGzWSp4MEma4OfDqISzGjVerf699KH/wmyC3bgZvAHY17ShkW0joNL
	e4/zhErvLEMKnf3kCEnuQcaod1LmtrguHxB7usta1EoyzG6MGoh+LsNJPrDzdRex
	PmgYtQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvwk8b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 05:00:37 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b69d1f2a18so2695643b3a.1
        for <linux-phy@lists.infradead.org>; Sun, 06 Dec 2026 21:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619637; x=1797224437; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WfKFVOVi2O1ed4Ch5rzQr4O9YwEpp9y1kmpExF0X+ZY=;
        b=El/IHVdDL7BeYiOfQLuKyFgYbm7NA/JsME2/+txXLj/Yrxk5lR/CVyswqhMVXDNJvz
         CcAKi2ixUqpOckpKdG0QMClFEZpMa9l00bbU0ojgydyxH/xro7GoUATNOp4lWGsYtAyy
         jWjCVzD2ABQ55bQ4xMzBnMXne/DPbANyNxf/Nv6/ndIlmQgxZQaBy2MBCmO79BKYwI+i
         BHLAusdk/mIS6W3dW0K/Zck4t3j+pCa+BAWOMl5EH+KUMcvtT4vwds3plxCdi7o80/HO
         aliOr/XiqB8LjEo3vYbzEeieMrTRjOmjjzBktGvRtohcnGKmvu3v3ajac/21IQ8ZUR+n
         qCYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619637; x=1797224437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WfKFVOVi2O1ed4Ch5rzQr4O9YwEpp9y1kmpExF0X+ZY=;
        b=moG3HSqP+JIh8sxJjLcENZfiG7/GkEoKaFiq5isjA/gYqGeRhUEHvHI9n1126Ahxnv
         Af06Zmq4N3b2sSU4LuaiGbmKrJ7msCUhxOWglmYH+gD2Q0Wi87bMZ9q7pFFMt5T0SshH
         MoQEmiSy2VFkRWUbvc47DUyKPAIO9gpGNkG8tTOcVaj3B47ysf1fc8XryA/ZUANVXsIg
         9/AnLE6a8DLYcubg040amSzktdO1zDpEPwAv/V59A1CTpr0TF1jJB3AzPzu07Z3ls4Ed
         ZQpVfwQIdCjm3CbChM6VHVmCbyicO/mx/wroZ1vouaEBX69F9HJEeHENvxIqAqy84Xo1
         tMcQ==
X-Forwarded-Encrypted: i=1; AL+hErGk6PEQLhDVruU48DxxZdohkwbm1Wedkq206Tt/svhigpbxaE0Ba5pvmWK52wfbDxx+q/5Zx0V1irE=@lists.infradead.org
X-Gm-Message-State: APuU4Z+4u520eYoYABCNvwDyWtgHr117lQXe3jgJK4M2jMT0iOLIK2bC
	BxOsdjaVeE6q2m57+VmdZ2GkwQIaOzcnLPGjmuV4uOTDxWTMufB6osGOM9euc7/K0wS4YktBueK
	rFugBLbtkPhiNlb35VVxelmLCIlzU24GQQF+AkPE8Kzsf7GshklheS5mPau9XLABwcNxr
X-Gm-Gg: AZFdTZdMg0EUXoJf7pQOj4AuzUh/K7et+e8ETMRHcybGmERe3WDs+VsjQd0BBPr5NCE
	HtuUrml1Now1TeiqpfdhQ/C+xapTGCXLQCs8mIHLrfJ4XfHmcWO1neAbiRS2BM1Lzx7FNSrgO3K
	GsRwNwrXiM2oS7GBqIXRPJfogXV1h19fJJOjJeX8i/p58Nho86R70wIL3XQzSl3JXPiBiYl53mD
	LLSt8NOPKzop7QFgKkAq+TIbyCu0mAPovyjTLlunET+CciJpPYtgo5IuXHj801GJI/38muGU8Ky
	99/6MF7baJq8jJIVJ3xOZh2auGe2NT6rmGgSszWzwLkK9Y4+Xvq70aiGuMUm6EIGrqkYzUwhKAU
	aoU56UhVZrFpo5wDsA5FNkTiCInrbBBbTBF/ckIeDb0lHhtyJdpeNVlYFzhXI7NZb2WiN7ifchX
	BOwkatX01uTgo4oipKsRDDngnGoQYN
X-Received: by 2002:a05:6a00:c8:b0:8df:ec3b:5970 with SMTP id d2e1a72fcca58-8dfec3b5e15mr2408944b3a.3.1796619636595;
        Sun, 06 Dec 2026 21:00:36 -0800 (PST)
X-Received: by 2002:a05:6a00:c8:b0:8df:ec3b:5970 with SMTP id d2e1a72fcca58-8dfec3b5e15mr2408931b3a.3.1796619636100;
        Sun, 06 Dec 2026 21:00:36 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee41sm5174994b3a.12.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:34 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:20 +0100
Subject: [PATCH v2 3/8] drm/msm/hdmi: Split PHY init from power up
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-3-844fad3d958d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6003;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=uWdb41Pa1CfefGZogLsenGIvtu+J80RDg6l9ABMXN4Y=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1rAX+BEt1v+EFi+klU2CNgQ+aB6CW2u3cLL
 WWfylo2M+6JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9awAKCRDBN2bmhouD
 1+/VD/9/mSJHOvmFI3m16lnacY2FrKHROQFcF6Pf0dy2hncqfotsQzrQjbwoXrJffr4fToNdAXA
 rxYahmN9uoWgRaSguZ5ZWEdalebHlQla6I8GTSY5ligktAqA9ovw44L6LOQhseYrcR22j8XxpzO
 oNwCwJZz7uu9xBDsnci+0ERxd3k/t27plNU0Xhv6xu0WRjnw7pjZZmSydmwFOTGOCcNsJ8A71Ht
 4zZSP6VgG7Fifqy0WSxYOykf1t8W9Ra+IOGRbd+upWAPHUovR1h1Q7aqnWz3iLzyI1dmsmD6oJw
 V8OJwhozxa1Zx/R56rPvwAG6NCK/JxXju1S47e6WwjHJIEFr4kuPA3AHJtVy1M/cFwnoWAx9fiR
 n2BolEUpneuchXsqCO49YIZ8AojdZpAYC3+JMzAYpdpf1q/6ro9LYeFH4ystyOv+pZFNbjy4ZrJ
 R4aE9Kcx5vBC9llyIR0YGcYKgsVh4SpqJbjszMMVUgthAxber+Q3yGXXF1+upQBHM03146wKdcD
 PeEti0e9qmPudkkPKerm5pPsuX0q6UXlIZZgCujVogyu3LuuxfrBu+w8WsJzLyEHz6WiZkldwAG
 Kfpn44GRBeDrakmaxjtT8iDew7MaIomub1CZbNUZw5Wxw+pYSPfdTIPCZCiAzrferMAfM9I5dgY
 mbNrMMRSFLLJs/Q==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: ybwMxRWKrdrnhNwlMg611UYFQxFmiI5c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX6oW4JpEQtZOa
 ZVSYVGjr+bJM0vxy0PdyNmM7kM+YIwgQ3WNPYkB/Gju+gsMXl2ypfhgl5oY7s+6WyUSbckRNdb8
 GT5ui5tbYho+KcTuodkFtaTzNvw5W198EcHCbk1ZyBPG3iOPeEklCJ8mKlsS4S+75Uh8BbcGr8x
 H5z9PflG8J0xX3Tv/HlwTpmKpp4pkYGwrNINuyGTP0c+7i6RHEuFLI+f49rZYmr9AHKAi+kqSCz
 rvy8uPTpB2w+8gBVdSgHU8K359juIZr33GzKYAXgP4dBgcy4LhGWauaAhdO/28ypnIGKKqNaUUf
 b1KNf9C7UfkdHLK0ySwAgsr4/8BCoIgbU75CDEI3+hQLVoLh+N3Phu3OJWpPW8rgt5rc4+rwDUb
 G7Tn1LvuSESlC290LujgTTg987RPrTiX01yEiyA20nyBLhlPndU7OzN9eVHDwOZH030WL9CJTUS
 z4lCgVkP/iNysrLETBg==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b163d75 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=05d6VaHTnKNHruZ_zX4A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: ybwMxRWKrdrnhNwlMg611UYFQxFmiI5c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX1xgg/2VehnSM
 iFMPfDBiQCF5qisk9RUiMWN+a0sn3NDGdLBZck2C9J2Jo/u3gGMMLMZShPV48U6wCXZwVe+VyT+
 HeRTGkYFqVpa5ocLiisdCVbGyG5yi4k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_210040_278035_93848975 
X-CRM114-Status: GOOD (  20.34  )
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

Future Eliza SoC HDMI PHY and HDMI block require certain clock
operations, like reparenting pixclok to HDMI PHY PLL, once PHY is
initialized.  Similarly to what is happening on Qualcomm MSM DSI blocks
since SM8750.

Rework and split the HDMI msm_hdmi_power_on() into smaller steps:

1. Leave untouched logic related to runtime PM (power on the domain).
   This is done only once, guarded by "if (hdmi->power_on) {" condition,

2. During every msm_hdmi_bridge_atomic_pre_enable(), initialize the HDMI
   PHY with new msm_hdmi_phy_init() as it was previously powered down.
   Currently no-op for all the PHYs,

3. Similarly, for every enable prepare and set rate of HDMI pixclock
   (extp_clk).  This will also reparent the pixclock to HDMI PHY PLL
   later and should happen after the HDMI PHY is initialized (point 2
   above).

Commit should have no practical impact on existing devices.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/hdmi/hdmi.h        |  4 +++
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 48 ++++++++++++++++++++++++++++------
 drivers/gpu/drm/msm/hdmi/hdmi_phy.c    | 16 ++++++++++++
 3 files changed, 60 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.h b/drivers/gpu/drm/msm/hdmi/hdmi.h
index 436d4f9fe346..306b988bca72 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.h
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.h
@@ -151,6 +151,8 @@ enum hdmi_phy_type {
 
 struct hdmi_phy_cfg {
 	enum hdmi_phy_type type;
+	void (*init)(struct hdmi_phy *phy, unsigned long pixclock);
+	void (*deinit)(struct hdmi_phy *phy);
 	void (*powerup)(struct hdmi_phy *phy, unsigned long pixclock);
 	void (*powerdown)(struct hdmi_phy *phy);
 	const char * const *reg_names;
@@ -186,6 +188,8 @@ static inline u32 hdmi_phy_read(struct hdmi_phy *phy, u32 reg)
 
 int msm_hdmi_phy_resource_enable(struct hdmi_phy *phy);
 void msm_hdmi_phy_resource_disable(struct hdmi_phy *phy);
+void msm_hdmi_phy_init(struct hdmi_phy *phy, unsigned long pixclock);
+void msm_hdmi_phy_deinit(struct hdmi_phy *phy);
 void msm_hdmi_phy_powerup(struct hdmi_phy *phy, unsigned long pixclock);
 void msm_hdmi_phy_powerdown(struct hdmi_phy *phy);
 void __init msm_hdmi_phy_driver_register(void);
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
index 49587927e8a5..760d4721b201 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ -14,16 +14,20 @@
 #include "hdmi.h"
 
 static int msm_hdmi_power_on(struct drm_bridge *bridge)
+{
+	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
+	struct hdmi *hdmi = hdmi_bridge->hdmi;
+
+	return pm_runtime_resume_and_get(&hdmi->pdev->dev);
+}
+
+static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
 {
 	struct drm_device *dev = bridge->dev;
 	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
 	struct hdmi *hdmi = hdmi_bridge->hdmi;
 	int ret;
 
-	ret = pm_runtime_resume_and_get(&hdmi->pdev->dev);
-	if (ret)
-		return ret;
-
 	if (hdmi->extp_clk) {
 		DBG("pixclock: %lu", hdmi->pixclock);
 		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
@@ -33,7 +37,6 @@ static int msm_hdmi_power_on(struct drm_bridge *bridge)
 		ret = clk_prepare_enable(hdmi->extp_clk);
 		if (ret) {
 			DRM_DEV_ERROR(dev->dev, "failed to enable extp clk: %d\n", ret);
-			pm_runtime_put(&hdmi->pdev->dev);
 			return ret;
 		}
 	}
@@ -51,10 +54,16 @@ static void power_off(struct drm_bridge *bridge)
 	 */
 	mdelay(16 + 4);
 
+	pm_runtime_put(&hdmi->pdev->dev);
+}
+
+static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
+{
+	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
+	struct hdmi *hdmi = hdmi_bridge->hdmi;
+
 	if (hdmi->extp_clk)
 		clk_disable_unprepare(hdmi->extp_clk);
-
-	pm_runtime_put(&hdmi->pdev->dev);
 }
 
 #define AVI_IFRAME_LINE_NUMBER 1
@@ -312,12 +321,33 @@ static void msm_hdmi_bridge_atomic_pre_enable(struct drm_bridge *bridge,
 
 	drm_atomic_helper_connector_hdmi_update_infoframes(connector, state);
 
-	msm_hdmi_phy_powerup(phy, hdmi->pixclock);
+	msm_hdmi_phy_init(phy, hdmi->pixclock);
+	/*
+	 * Re-parent clocks and set rates once phy is properly initialized.
+	 * OTOH, TX DATA on the phy should not be enabled before clocks are
+	 * configured.
+	 */
+	if (msm_hdmi_clk_prepare(bridge))
+		goto err_clk_prepare;
 
+	msm_hdmi_phy_powerup(phy, hdmi->pixclock);
 	msm_hdmi_set_mode(hdmi, true);
 
 	if (hdmi->hdcp_ctrl)
 		msm_hdmi_hdcp_on(hdmi->hdcp_ctrl);
+
+	return;
+
+err_clk_prepare:
+	msm_hdmi_phy_deinit(phy);
+	mutex_lock(&hdmi->state_mutex);
+
+	if (hdmi->power_on) {
+		power_off(bridge);
+		hdmi->power_on = false;
+		msm_hdmi_phy_resource_disable(phy);
+	}
+	mutex_unlock(&hdmi->state_mutex);
 }
 
 static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
@@ -337,6 +367,8 @@ static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
 	msm_hdmi_set_mode(hdmi, hdmi->hpd_enabled);
 
 	msm_hdmi_phy_powerdown(phy);
+	msm_hdmi_clk_unprepare(bridge);
+	msm_hdmi_phy_deinit(phy);
 
 	if (hdmi->power_on) {
 		hdmi->power_on = false;
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
index c805724dfda7..9a91151d7e4e 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
@@ -104,6 +104,22 @@ void msm_hdmi_phy_resource_disable(struct hdmi_phy *phy)
 	pm_runtime_put_sync(dev);
 }
 
+void msm_hdmi_phy_init(struct hdmi_phy *phy, unsigned long pixclock)
+{
+	if (!phy || !phy->cfg->init)
+		return;
+
+	phy->cfg->init(phy, pixclock);
+}
+
+void msm_hdmi_phy_deinit(struct hdmi_phy *phy)
+{
+	if (!phy || !phy->cfg->deinit)
+		return;
+
+	phy->cfg->deinit(phy);
+}
+
 void msm_hdmi_phy_powerup(struct hdmi_phy *phy, unsigned long pixclock)
 {
 	if (!phy || !phy->cfg->powerup)

-- 
2.53.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
