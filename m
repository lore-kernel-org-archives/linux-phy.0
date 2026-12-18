Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0A1606A687
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 13:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wfv0KRcc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nwm/fXp/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bR6kMuox
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ii0yx9a61knmAVV+uAMytFCvnaEWr7qH9Wg6zyPs/14=; b=Wfv0KRccG8Yq1HUHJVpr/Ro4ML
	cUGoPEXLzqSTBGZRJg4joBNqdzsZArFug/+fvvFKrODIiDQxGPPwkXiQ6DFSXOwDdIyNsULX9omF1
	lGGT+wbGAusbhz6A5BQbaVoiz8P6psjI4FrSvkx/HXjc/7tOyep6yZLjYq83Q7+W5KoiFyP1SqIKa
	KLaAoa2DdZ4twZ9PxsKJp/HuqaLsvKLUvACiz1zXASmG5RW83ZJi9sBHilJHm3hO6ILjeVtVjLmUf
	D2/yGp0jLEeoamNK63cyZGjuUiryEkiOcZtrfg3spJcdm7Oymq6gK1H3Nhk3IyIAee3XSljhmp4+x
	0DOQH7JA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXij-00000002Xak-13Tp;
	Fri, 18 Dec 2026 13:10:01 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXie-00000002XYq-1BFg
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 13:09:59 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICSDZ51634027
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 13:09:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=; b=Nwm/fXp//gsfo7ga
	Y07cBrReURJRnDJ4uTRk3IJKpHAXLv3eZOF306DUEILymeBUcKcDtAVgXt6tpZtm
	wu0LVZEuyhLBg/r/4Vq6YFtOcdhMRbG4rYsFwoMVJ5Clm6pnjDgRkBlRkv6A13mW
	ocuapTdybev0f5PufEf7n+dTRwJIvxhOEWRIVl++047xA3V/dSxVpLhBXqUr4TIl
	C0PsjKfXyYLcwkDIl/6A7SMYY92ecA/xhZYg9qOOSBMJGlpNuYLJFsY8+xBOPd/T
	88Etq6Q4gXen9HGKa0FuIsyoACyFQkt0aqwAd3xrOBOmb7aF120V356WGad15N8O
	VO+aZQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3r5hb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 13:09:55 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2276936b2so573642b3a.0
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 05:09:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599395; x=1798204195; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
        b=bR6kMuoxs4kVAemcdTji4LhofMKQ69BRCe6aO2yPUCagY9h+EinyHQVPMSsd6e9ceN
         XMXPHa2j34dcP39NcfWHQfpFxFisKU4cMglb/48+Il0AIAHBB3b5KHLmSDGMU4dlrC+R
         xGmhRxIA1UfSglBK0X5Dv+HvcPtCH/CbuNEqPWJVSPHtf/iSlUHfmZLrFPWE/j+UHcaF
         EdUlZEW3qvg4uvgidTisjJWG8RyOC+a6MN4HKzlOg6RSi/AalLSjGvZlKRHodWPwZlvb
         B45IuSuJ+HE5l0tXQrtpwh1qPud6UUxBb9WDPTPbWDrqyZdJS2LpcETVVg5xbv7K+vYc
         uteg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599395; x=1798204195;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
        b=GawfdAp/FbovPlPAbmSNlNGbAo1wKeEMfNui496qZactNto7m2q0eLoNrGZ96IqXKi
         x2UMThwOUG604a2+IAXcKFz7kpAjYv918LRVqjJGURKWxQ+gY3altV2Xp4TOdxeX3jfK
         MSJPgaWwA8VtTD6yuJjxts7Cq7mIC8r2q2nSIeghG+8LU0tPkLAa1k0ERLTEKwObTpnv
         jExgI+Qg43S7pr2Wxa5Z+xuWpbdiIeWuv08aD3vEwUoYYRMgdQJtMAW/lA8Ko0hA/LNX
         N1LIjBXNYyrYbpDpeorv9xLzu4AWuolavf/uZMCcXBmqAmjhpxaedoqvkUAKsAyosjbc
         N5qw==
X-Forwarded-Encrypted: i=1; AL+hErGOoPLi2Wliei1jHAAnQz6zoP5Fz4ZwARPSBHGEeVFFZ8Ik4RJpa9dRQmrLfUvy0YLNJe7WVGDT2AI=@lists.infradead.org
X-Gm-Message-State: AB4q+uFkPB3R0gmWpkvt7L9JWewr0fUKYQqTsywimjqgXMdR9AUyCmmh
	HhSKnBEDQgDNePXjYBbKNWc33TMSFVYV/ZoycguBKxTFwtdD4Fwc9tSlf6okBKRTr4q7k+xIr7X
	nZZbW/LwFZeHCTmWolBAG7UKANmW4fQBmmiTuo+yVcjlNEx8bpuG6rQHbtSq4xMVCTgpU
X-Gm-Gg: AZFdTZfPAYPnnlX5UypnnXCJhOG6zmCynjHr/V8h1Nw52hxiCswDYzDW5kRy1PjG7YC
	Q7nJz97qgxP/RJe1IGA8krbG+tOHpBXIuoSPvob3X1SNHxJoDspI1SH1aoX2r09gzqwrSVr35Ay
	UsuxZ3Cl3TdQW+4pxno0w8WN2l2y/j0gwfQ/BjYefYUCyk0FB7pGtAkmbW6yU8XKp6W9c1M138W
	11+QJKfgNKrGriz3BsgwEExdhrP9dkvLFfKqGxkq1HiBolp9ZBpyNYfHJAEJGUvOanUcneplpo1
	bmC9tRtHGQmGGIOJzqpas4tE7BvJeJzOYr60lXz5OsWfk1P8qLItWAp0J9m4OhEgefEfIEx3uPE
	DGviL4Kmgu6nJNxaPZfoibTzBkWrXrcV8ctuJ0TdVXCoW7y6Ee4iBwpbcHvd0mLzIX5xCRLr6q7
	Wh+h91E3inq4s=
X-Received: by 2002:a05:6a00:2351:b0:8f2:3e79:758 with SMTP id d2e1a72fcca58-8f23e7908demr149528b3a.45.1797599395149;
        Fri, 18 Dec 2026 05:09:55 -0800 (PST)
X-Received: by 2002:a05:6a00:2351:b0:8f2:3e79:758 with SMTP id d2e1a72fcca58-8f23e7908demr149485b3a.45.1797599394690;
        Fri, 18 Dec 2026 05:09:54 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:09:54 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:39 +0530
Subject: [PATCH v7 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-nord-drv-dt-v7-8-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=1278;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=RvPNO+KwTrTfKoqbRpwW8qqFMx7Lx6FmIBXHmSwlWL0=;
 b=3vFIiM/+xM0ORfH1mvlO5g1TeezVaG1Q5fMcFkNIu5bkCptzEE45xAyFeBQ+dx7HsSmyxKchk
 Nu03Kn0SHIIBVHbpZOMUQsCgImUodNkjumYc4bS2Dm7VMQBpMHXS7sH
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: qs1OxgNb82n-P2PS-krIWs5DeD-3dC_s
X-Proofpoint-GUID: qs1OxgNb82n-P2PS-krIWs5DeD-3dC_s
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b2530a3 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=tTS4mT6h1kkz99yYBxkA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX7obqkY4C1iry
 wY4TbOJsNCO46isHx3TbKDhvNK859pLLZg4UZx3U/EUDqJ0kzAMhVtDgqZqqEoGVXiynigwwVjt
 F37qxcTjBkcJosS9f2u8JvrrPUevNg273X5gwKslR+gDFu9Vv4U8Mf0k56ShIY26xoxqGRok+j9
 f5e9Qc41RKN5fDwg4+GROF1ISmyRp74KexeuKNRHoPFORP5VPSl818Ry6DJDL35VsFrDICWAhsy
 xYGWFDYFi2WchZyicGinBRDOzssDaapQ0LQZsgigBNWdqpSGS+D0ds4rDr285FTCcq/8OA6BR6X
 1A1uzmgu+FbwcFMke7ltELjIy7wRs5og19CxAQg3IfDfDvAdA/Ua2BL9GLOwLiztjpf8By2uECB
 aLU5kbbUpVdbieTwaF8qSKRDcMLlMFaSWTgc8xMwJKmd3v3Cc70pHvmac2UpKfoipUJzJ5TsU8d
 bZKQONMDxi9U1ywdNGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX02xmUB0Gp0KS
 ZI2a34NHt6IAYHx6a/AWUQIJqRLYM+rXwtFdylHNZJ1ApbdfXiI5OrGCjqD6jJdTh46EUHANam1
 87AtClASWEeEYfAM2HnG76S/1hg+7p4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_050956_370790_45EFC065 
X-CRM114-Status: GOOD (  13.54  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord has two MDSS instances, each with two DP controllers. The IO
start addresses for the first MDSS instance's DP controllers are
already covered by the existing SA8775P descriptor table. Add the
IO start addresses for the second MDSS instance's DP controller.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bea5fc1561e2..f482368d8a14 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -111,6 +111,8 @@ static const struct msm_dp_desc msm_dp_desc_glymur[] = {
 };
 
 static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
+	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
+	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x0af54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
 	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
