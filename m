Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3833606A6BD
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 12:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3MC7eSW0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CN2LCegw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ST+0vJoM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ii0yx9a61knmAVV+uAMytFCvnaEWr7qH9Wg6zyPs/14=; b=3MC7eSW0zli6hjZjWScJm35a77
	dFh1XHQ8ozSd/hri00sRWEZc5Dwm28z01XPHcUU7mq61K1J1vhBJW/KqMtz3wl0GXbHbrqydlXud4
	yjZ9qcOWDvkJc1R9Yyhue9LLy7s84X7ayryV0vAXW3ZN80IXo7PU6wMwi7Lm72bOzirlnfgux8nhZ
	OgtRVpC/6utTR+XdbVGbFow0C+hdo932IxCBHLmn40Rt2Yk9x54RgKgL7cRhDQe/q+nlbdcLCfH0b
	KGgXahr5HQwRnwgThk7hpBwzakGhz9uDDRfGpJ4tFmBAiZzpXF8x/rFjC3uJ8KlDkEupvr1P9/oHb
	T3LN+bnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXD2-00000002QmD-29oM;
	Fri, 18 Dec 2026 12:37:16 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXCl-00000002Qiz-1Mxz
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 12:37:12 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdva471308
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 12:36:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=; b=CN2LCegwaC3u09UK
	I0Xk/VlA8MRx1HJvmW7nVN50tg6Db6yxIwuCBDunIqXhvHDPWANujNGqeSdsKEaG
	UIIdmQ1hb0CI8oCLOnBE+YPyUvGt9b8qDrcpaa67sPdibz5PmuxjZlpMcMztXaoC
	d4OQ4EaCJct3bJ4EWAPEuXGQVs2dduzrKK35JQJVYuVdjF83qA7ZKVg6l9L7ZTHv
	ZeRqwHNzFHyF6E4kOFKX/uudd1ANOvLEemDw0uSeIowi1rFE4MjDlGN9m7fxwMQr
	d6GPBeyF9j7WC1hTHCqEsU5beLz6MwdsHJ6JSdYC5Ksdc3RvsPlOlbaI+vP2Gh48
	Z6FLlg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9ywg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 12:36:58 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b958aea9f9so723876a91.1
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 04:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597418; x=1798202218; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
        b=ST+0vJoMc5MEeYrkQuMA0XU8WUE+d/HFJlCDPq4Kv+ZzSZkRWpDmKCEjbGBiMBAO8x
         WQkzck0ZquUPACRTiv1MVkLRzZd+9RxjE7dwkOSJ6r1IgvGF0msfSactd+6mqI7wMqJX
         IsEw3GGLbMvNROmRiyCotxqsJHp/9QgQdNKq6VVNesNwEE5dcDg6ae6IL331xTa2ulc3
         fhla4lZXSidtturxLbTSA2oZNZds8gbpovo/5j1thRlWlf1vZsbQ5vNPfsAG/aDRhjMb
         AhPEUYj0gx5rDnefrymdeARgxr92rqS86uWAlJ+8jWjInzAHo9jo0WNnCUFE1QLYjMqS
         3uFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597418; x=1798202218;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
        b=oNvXG2yT5KnsZ82oi9y3zIiBQFw5iJQT5sl62Uym654i0FXd8RPsA1k53DiBXK9oMW
         pG7o/O09tG9tbLiKvNKwQ3y8IOGAnRWgT6oegmtQFCxSk/RlHc7t9c5hpSWKKF7dWg5k
         hoEAa9L3YFyxwQwo2nwdMOWR6gZ/UcMWPpPBbMUH883uyWePmy7z09atn/CPxHfvLyn/
         27/wT1E84paXCR+la26IOxniG9Y6GwNPGP+adMQzqfePbHWGY/3qTS4abqVU08KNxoTt
         /KAI0BScpPzL3pcq7eJVYdT5qYFZOMUvxDwiHWe4T4gteUaLOh34tvpIA2U9pDbCpAHo
         yGww==
X-Forwarded-Encrypted: i=1; AL+hErEj1bUeZ92LJTI/s3sExNHMhAWJIL4t1e+tjbVvJEJMvjRYjzBBp2o1JrVaGJJbHU5xIYU7kwYaxao=@lists.infradead.org
X-Gm-Message-State: AB4q+uFVWOyH39Pc/n/SXebpooY55sYGYsg/9tNIheyDl/1W2LXyD8dm
	1z5XfBQzzPq3Whezo6ClUtCJZxprxeTcyLDzDIKLeiuumvONdFxMWOyu/wRa2hczPbfFy2zN4tp
	xi3ffeGTfMAEoX6W2SKG927y2T1GActzA/Q0Xuum0qtu3KJFIehALHq2fKXp6yVSPGybP
X-Gm-Gg: AZFdTZeEcVWSOHs6B5E2GvZ1iasnw6i0kdau8BRszBdHQeeMhUf/ui7J71XEYn2yVSU
	YxZpVkwycpjisAoSYSM6sTrH99IOKJhZJfrM5boi+k+qvQPcHSV7zoxLH65S4ez1V/GmqXxdJZG
	3Q0LBaHgkSg/YNbuj1mtJX3BE1s8YTwDvwTFM9lx4h+knSNzQu2ev/x513dJog8km+rjdf2Ot9S
	9fkaM+USdZBESwWbP1PLpMS/GfK/ZMMOjnDSKtP5hAfM/7x7wQPyWaFaV3BSGRVrJy26vBIOgjf
	BOz9jkZPaG/YtcPJzOSJTeVMCGS8sgG35gkRUwB7UeF4k6c2Cw2nIIgvY2YwScImB2NRxehSDOM
	hoMBfZUSOLRZNzVaaanRcg7LjCv9Z37y+lvsuDQs/6Iux0aTDhZtD8V+JhWDvn/AxIwESXCtfC/
	9jHklSLCyv4vA=
X-Received: by 2002:a17:90b:4f48:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3b97000836cmr3114465a91.10.1797597417798;
        Fri, 18 Dec 2026 04:36:57 -0800 (PST)
X-Received: by 2002:a17:90b:4f48:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3b97000836cmr3114432a91.10.1797597417313;
        Fri, 18 Dec 2026 04:36:57 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.36.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:36:56 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:43 +0530
Subject: [PATCH v6 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-nord-drv-dt-v6-8-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=1278;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=RvPNO+KwTrTfKoqbRpwW8qqFMx7Lx6FmIBXHmSwlWL0=;
 b=fwuoHIGb5QMxKr4P7gMjSUrDENQILoc6oWMLEDwnJBXeHfZAGy+GOzZRiPoNWN54mSCtjffAj
 /FvcVE7nftVCP0F++UMYWoihJ8fT+6adKI2jRiBH2jLReRsBlCz1Gi2
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXySYHGoRQbTZJ
 dk3ALmTPcFWSjOmCiD/WEfE+9HjVM3GXgVxbKRQZn8lycsnjd4l2JyeYBnHe62B300ypnEUP8wJ
 96SYN7V0XUk/gW5/qJjCfy8bmKmi05A=
X-Proofpoint-GUID: znJ9iyn5kkiv0Qb2V6NaiEaLUMyKMqM9
X-Proofpoint-ORIG-GUID: znJ9iyn5kkiv0Qb2V6NaiEaLUMyKMqM9
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b2528ea cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=tTS4mT6h1kkz99yYBxkA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXziT3V5yAZiJO
 LKPiLoxXY2gy9a6jQjLEwatsYrFGLd4j0pb01CfGOFKuG4SKtZtZkq7iUjmv+DQYD2UrRpN5lP/
 21kO+5mk4KPVfaryUOZhL69VQpVC9BsmjK1EU+vwaP8AtOPOWumwkK2we6DSksh2tTZy//VWWHt
 YQVruEd9GklTI+wHkJOdlRNh9GRvbclcH+JL9Se3GLE1WaA6BBs6SeMysFb/0HQw9oaHQ0nC5EX
 e04LrqbtWvYscGmGwjvMCckSv4Jv8+3BTtIyrcHHNaNS5Uz2MVz/VXFNW8ej7FXvmO5SY65yAnh
 5nS6kVRDzgXfZPrTrDfT+sVtwY57ou6MiUh8FE2BXNouWFTSVGgRSozGPDHF+N42SjwWP7+W2+H
 L1SR5EZJEB2u/PtoA7HM7tlS+U3UlQym52HbjhxLFUHB5xgLVJZ6L505lGBXZiJu/b5hrlfuemp
 5yEPW1BQSys1ehzNF9A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_043711_504940_3243E0FA 
X-CRM114-Status: GOOD (  13.16  )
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
