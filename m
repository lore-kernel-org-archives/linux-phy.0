Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5317C60A262C
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 14:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U1Dsxh72;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o3p2jMo/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJpDLOZa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+EMIPQPO4JfbRpvvPQ1LSYrv1Cs0F/uESEFoy52T5ds=; b=U1Dsxh72HXcv+foSs1WmPDe1/u
	Si9slX+zqcT4NyiT277Fp13ozZqTK+Va5Bmfysq34qYU0Ey7Y247JK6RpF6WxWhYUfo/ICCgW4yhM
	knesptv0KqzHwb5tDHKOyKhjbYS9Z+3ZfBsaJcesMu4Ar2PNMBA7s75WbjvQZ7jyXZvfSUtSS74ex
	rM1JalFHYRdFwlSu7XC4/wPJp+UnYQGMxBezUFfEWm4os0rRhHeSJ4AWQ/XYB+eo3U983Je75+p99
	iEIYHtToZDJC4+5SFbOjyPUj5a1JTuzOUN1KwuihB2jy/YslToO2wXid3gXkS71Mxsl14lFEEl0qD
	R+m5f7bQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdzc-00000008FMu-0Ekh;
	Mon, 21 Dec 2026 14:04:00 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdzX-00000008FJw-2lVg
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 14:03:57 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBhusW435807
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 14:03:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xHNZmv481Xh3ballqJ0ajyMiwSFBpXQnur2olfNnzas=; b=o3p2jMo/iVELPyzG
	ELxLc9lxrd9ehD5NGdbwrbXvRpHKwYvPWFytO84zMKJBXQHXwJvSOAems4V862vA
	KCoHQP0guWfs8s3AG2sckU4yMU5H6ThysM2/VVfJayJ3BitMj9nV+iYAri8zLg+O
	tRoDKVkQZosEC8tO8hmEM0i1EKKBhiC8BN8a6OAMF4CbpVEY9HKFOf3Z5e9vzka1
	bAnsrvQvDi//ZU4Z1FnFRdIOm5MbOtdruVaClFiGAhbeafv6P6Z1nPSia7NMvVur
	ph2IIRYT38opvrg4LwkiALBLWz23vSTYbgdi1M1zyIgBhiOAXW/+MnvhZ6wADPEm
	LMO8Gw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3ge8dtq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 14:03:54 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f03e1a0f55so3627910e0c.2
        for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 06:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861833; x=1798466633; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xHNZmv481Xh3ballqJ0ajyMiwSFBpXQnur2olfNnzas=;
        b=UJpDLOZaQh/mTSI1FwBSvaHA3yJV3LpH3+lgByAscrzXzJtXnICppOaQrpyQzctAv+
         0z6K/dXqKv7jzQymclTJAZ2A5xgdGSh3qm0NB8E72w2jWuovr4pD4YUl3RdphmFaFGbu
         qDKdv6yXEYrH77a5w4fzsG1OozIS7f2PAKXRsQn+cBcrDNRRRcQyT6xrs9w/gF/Leuig
         lix72JILL+nr4weIFET+vfhjizvElM+7q8lxYxGpfWCNU4KAUb0kC5is8i50bIFf6+M+
         EwahJYyPlzkOT4il5HBvAIFRVzviPYNK0KtWzXUM94hPfiO6A/ffwpbzam8Wd278361p
         g4lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861833; x=1798466633;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xHNZmv481Xh3ballqJ0ajyMiwSFBpXQnur2olfNnzas=;
        b=saKadI2SiAvZRYULjJG9mVrZEo39SENAPI+5+cy1C44ExxjnFxAKBTS6cfYNsHqsn5
         vkMoV6iL/SVOu3SxMjnJiBD7CGcvuWPTCf19bnrU576HMP9p073mjtmwImPk0iZi7zkB
         JKNDYFTrg47cNM/XYNWi+qyywpTSERk/9YEMHq0tLmqrtpQHtoZDg5TeSUWCcupiAMA+
         fs5PNX3XKpBDsCeBiQyBTPOCAzREQDg5rPjA121/6m3pEmFvrXPKv462Kc8CnJJCYNzM
         y0mXjRq3XS4kNYFiZWxWpjs00Wv9Lj7BpJUxamx2XAi3KsvmYfS+Z33Pyao8ycxC5WnS
         ZEEQ==
X-Forwarded-Encrypted: i=1; AL+hErHbx49zvwP5Pc0QnvqKKk72D1JDumnBJc964FTJ2c60jqUL/Ze6jrElwT/+Nu3fqAzLR7gm8WYKBJM=@lists.infradead.org
X-Gm-Message-State: AB4q+uGe3XIzuWfg3/OLmrMwIHxwBDtZK7/6vLlUH/w7u41fefHUcQY6
	ngwXoANhD5JWFeisHBsZzWzxB2OMxVoCUAm2MK/j0T4wY5wmfbR34VWPumgf8aMdH13n3diQ/80
	IAHSG5Zl3itRKZNObODK3eI/OObwk3T/Q9xEV4ZjS0xadE2AadXpKfCeoEc8yNZhNlnGJ
X-Gm-Gg: AZFdTZcAZa/mVO5tydDr5mQOJ3MJW5hfMaPqGACOeCwsUNSZHWCewEGr2XZupRtUvAI
	NPwYW4FDq+FX3JQ8IpzlvmmYEBgARFs/N8EMUp2o15gcvcJAgVF6OcB5VoDommO2Syjzzo5iEYI
	LcNP9iKQHMmXO4WGH60Ri+o3SbCJCj5jrtLX4MXDN37okFHhEIzlkY3csgnBPiiofrjXZcCzJoa
	80wP10Iah3VKbHP7jrjOUNHin04Is1nCJBHyc/6pdPalJp1poe1VpWTC2l9P1z/4WZBG4nd01TK
	t/mzCI19YTRU+oAV7T5kBeCiZTZMb392l5SeZnvcXIB8qiKDQf8rCe6ZYQed8mGELFcSAvROLfT
	6hYpKwg5qQVN5FLAx6hnbl7amZyoM/zL/02JyZAxDrdA4gcy017hOybSUFHma2tmPwOMMTU/A6e
	bGXihsSw==
X-Received: by 2002:a05:6122:e22a:b0:5f0:464f:32dd with SMTP id 71dfb90a1353d-5f1d9f308ffmr2350519e0c.15.1797861833197;
        Mon, 21 Dec 2026 06:03:53 -0800 (PST)
X-Received: by 2002:a05:6122:e22a:b0:5f0:464f:32dd with SMTP id 71dfb90a1353d-5f1d9f308ffmr2350469e0c.15.1797861832761;
        Mon, 21 Dec 2026 06:03:52 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb184sm171842166b.29.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:30 +0100
Subject: [PATCH v3 5/9] drm/msm/hdmi: Add support for PM OPP table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-5-cc003c7f5175@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2697;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=bGsGKP+7o5v6vleMy0ZzTbvDvoe9zJgpJdLOZfzhNz0=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHBfCJqM7OecOLp5tyA+pi9GWUDxFZHNK5Jk
 M5HbHD1LtyJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxwQAKCRDBN2bmhouD
 1yb8D/4ymaX6woIyngQx+TFzr+v+HbAqENpzKkL3+DQts1r0sj7VVXwPPVCCNYgUkFdd/YLnopO
 2WfbtJSNdRFbW6pNZYvZilawSMTvwnwAfhTV7vDXarAr0woeQNrcsXolEWHgi+6uLz/liz4oyd5
 hlmgZc/ljOd1LjR/GisAvswSrEL9jHwEi6Bn0kGSdbKixVZh9p3MJPkf2zMvu+GwGPaZzzP/eNj
 EXFkgRrKv3pOmFKCUrxV6i08vno9LS5BJ7MXKgO7UNzzx/XfIalksUV32814UjLc0FmgaG40aS9
 Qb11vCR7jAEHg/WKecltSgbBhYlGuobwS1zL/A8OVLkT43Xz9hvy3GWUnKHCSPrBjT1DlVK9HZe
 dhW0U02xCYxw/I7YCcmJQe40E44hjEemtrdpTzUDM9eHZk9QteNrwmvKGTRCX9GeNHFKzyEu6A8
 BjA37dVcmE0M9qjUlOeJ1smgqPDEX2twf8LbYt4Waq4gLBdo8DuF/iu1YQ7ao0zT/2djb3Pf50p
 uWmk/cQRsl/lbkgPgwF/1yq3tvFAHVFVng+IRrBYYVu6mf+7p2BagUEldPPQzupORmoCQ+qz8BP
 A7MdBXX86Y3BCP7Bjudg0ALN8HUE8z5MT81lrPYNS2InLCKnK3QUsOyIE0b8qSct1heOTc69+Hr
 qMhN8q92g5Tam3A==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-ORIG-GUID: gDlFX2GTZpck-UctRjfSq4g7e555hxdI
X-Proofpoint-GUID: gDlFX2GTZpck-UctRjfSq4g7e555hxdI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX/PwtQE9DPIsc
 q8/coTYkxY1LAPPA5dqLJRvP0tWSSM+FOcXFqYlHeHhduMJqtrNjKeevE9a+QxqgG0TJ/kWFjta
 jpUr36xnlk6P4Q0cNJdLMBhj6O+KXSRYQMfyf/FYh6+808IeB9/aYAKR2n9ujmv38To9EsH8ZT/
 LXjGMVT+ftlqlS5QvYA7zymAgJvkyDPQbpTLu23Vueo7iZ+6X7mbn6j02qHI7qf81BoGWIb6B7x
 0JBctRVNYxQebOP33edcsRs1dC3xpIJwYeyHdckL5JOqMqpLDZGw3KALbCl2sQ92d4nvx02vL9e
 rU1tTe3HsLwVRtfp9o99ejX6vBwiGn1xUKEonZzSVCh44dkhCaYIvOsRPbiRW+HbJ7QQDPiPVQj
 +LgHyFejh+mq8uvGWGs3gCksmF/yeUV0gEvxFpS8XLxb/+yaqvWRNLGXWgylPL72KgaHuz/kIPG
 +T+YJWHT/rkqq7stTpA==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2931ca cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=okbY6iKQDyIq8oE6p24A:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX9tDIsa0qODHx
 JrgSugGPFRzEZe1Uij0Gd8Igd4Ah2mKrMbQ7F+5YwIb6pdrsr0Qv/wMoWCb9T9gofH95zJlzPMC
 pD5T/fMVbtHrwimkm07jrcLOwTDlQsc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_060355_819533_15A9E084 
X-CRM114-Status: GOOD (  17.11  )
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

Allow scaling the domain rails with PM OPP, which uses the pixclock
("extp").  This allows proper votes depending on requested HDMI pixel
rate.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/hdmi/hdmi.c        | 12 ++++++++++++
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 21 ++++++++++++++++-----
 2 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
index 6c41d064b440..45815d59189b 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
@@ -366,6 +366,18 @@ static int msm_hdmi_dev_probe(struct platform_device *pdev)
 		goto err_put_bridge;
 	}
 
+	if (hdmi->extp_clk) {
+		ret = devm_pm_opp_set_clkname(dev, "extp");
+		if (ret)
+			goto err_put_bridge;
+	}
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret && ret != -ENODEV) {
+		ret = dev_err_probe(dev, ret, "invalid OPP table in device tree\n");
+		goto err_put_bridge;
+	}
+
 	if (!hdmi->hpd_gpiod)
 		DBG("failed to get HPD gpio");
 
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
index b5f31c9744c2..ac60afdad2e2 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/delay.h>
+#include <linux/pm_opp.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_edid.h>
 #include <drm/display/drm_hdmi_helper.h>
@@ -30,18 +31,26 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
 
 	if (hdmi->extp_clk) {
 		DBG("pixclock: %lu", hdmi->pixclock);
-		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
-		if (ret)
-			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
+
+		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
+		if (ret) {
+			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);
+			return ret;
+		}
 
 		ret = clk_prepare_enable(hdmi->extp_clk);
 		if (ret) {
 			DRM_DEV_ERROR(dev->dev, "failed to enable extp clk: %d\n", ret);
-			return ret;
+			goto err_pm_opp;
 		}
 	}
 
 	return 0;
+
+err_pm_opp:
+	dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
+
+	return ret;
 }
 
 static void power_off(struct drm_bridge *bridge)
@@ -62,8 +71,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
 	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
 	struct hdmi *hdmi = hdmi_bridge->hdmi;
 
-	if (hdmi->extp_clk)
+	if (hdmi->extp_clk) {
 		clk_disable_unprepare(hdmi->extp_clk);
+		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
+	}
 }
 
 #define AVI_IFRAME_LINE_NUMBER 1

-- 
2.53.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
