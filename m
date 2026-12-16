Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E57606A324
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0RFBZpBf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n4fOKlFu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EdT2vcNg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K/+43zwre3Dba4uB0PyLB9q24PTaqz1OhXLzoq76rqI=; b=0RFBZpBfn7SRvR6OTvsfo0jqip
	+BRJaEOispwPRFdNRvYBJQrVbQmwO/7Ba8zXsrsUlPqsTyCz1uY+nQFzpawNhbsII/iDiW6SH8ejG
	kuBzRcrENuGkd12+4eYzAZ4k+UhKen7H5lo2FdNRtAOCMFXIcobSlrxpTOjTcmJLK5065PuPDzsT3
	qX6C5yN5PujathQqDlpjR1Wf7WPVc2IooRTJ1nzUUoNwAWsxAOTXPaDYM+5RQbCKLIu2Uw5WuPx3a
	Cue5spNPYxks+JpTv41rJdz+yj+vmwL/9bwnM3qKEsHeZ6698QDIaN+PXToe0J0kU7sX52qf7drQd
	g6adr1Yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcql-0000000BwK9-1sFz;
	Wed, 16 Dec 2026 00:26:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcqh-0000000BwJE-44df
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:26:29 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGgjg1982890
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dN+H5eI3sKYkTu+gpdtBX3kz4i/sF9udC5NG7E6USZ0=; b=n4fOKlFuaxNnD1p+
	4uxr3z9mcZaR8nX0gHBE3j6DnjXXjaXFpAjBAdUVcHhMvlpVcCB5gsPebO5ikA6c
	aLuZ9PdrIu5tSoUzPlOXr/o8r5Jcabx+UvDTGMvkXaZGTtECEq03TYD8H2H3r8S0
	IsRkdjazJJnJQmAn5oDDi6IYo7eSSucmZGdSa+RodMaaUtrOoTNdpfLzlYAmhNx9
	fpANhViZEjMRtUlqWmtAo5RmaqjJVyiIdtopyxESX3B1eN2wDB5eMIkYIBbRCiE7
	2/y1+/yyySNgTbRnaX59mGEeGzEUfhZOlvvjPAxzkRREO4MtQYyI0zHcjoY/U73O
	aUwO5w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0cfq1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:27 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5602c9d9e1aso20401731cf.2
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380787; x=1797985587; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dN+H5eI3sKYkTu+gpdtBX3kz4i/sF9udC5NG7E6USZ0=;
        b=EdT2vcNghWjsYi3Yd5O+8IZswZEB4Mm8V05n/4QP/xP0XClesvtOWoQTcOvP3uW3zJ
         Nk9ValuxE0bXCyLKm1y4o+lD0sHZIMf3hc01z4ZKqS7j+ZWxu+NEsWc0y+R4SnFMB09E
         BIW5CsuOOsybHQDdrKad5CneUBHY/uHZF5CdalHmMKV3dB0w04f0pqNhv8Zqf6PC05TA
         mGRNx9qKAy6dIv4DtkLRnFvH/8L52JF8k7WkeFVayHU/6j6daf4IoH02EaF6Rpi4/qUg
         E7CJwNWSvA/PUFPkrQBmFfmrf6z/0fTrWzpRzmuNc5Z5LWzUzypz1CmcWKNGydlSfU5j
         kBwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380787; x=1797985587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dN+H5eI3sKYkTu+gpdtBX3kz4i/sF9udC5NG7E6USZ0=;
        b=T6y/bKWwREJfyzy2C/h9nE9mE638jfbDgfySRAc99u4Rkn6hkRmGa8x2GiOTtw5Hjh
         tlVgGC3FWlEYfzKVk9rE99ati1Nx6XjeyZCxGx2Wwjznn3qkzhi+dECng119ES7bhDYG
         zkI4DSre+72aJ2B3twwMIktcM4U87cM9n4Ves5bIb/qLjmthv7aB0+ax2BOKigXX9vwo
         B0oJbmHpXu5Wh9PfVvJwm7uBv6ycakUBV9eFK7tYO57rgONaSUqYBHSNvqhhRLx633rA
         oVU+6U8uQWCzcFuHVWGzwY8M3zLjBZXtc3rhUdTV57kvSyR91OrLT96J8Fs3nEPJqGw5
         Ce+Q==
X-Forwarded-Encrypted: i=1; AL+hErHRsBp8U9yJsKU5rCRleGiNqRJ3COsbZ8DegFfbdt7z+4xkJLQNSsW3Pt8lLDWI9bemTLwtHEIRgXk=@lists.infradead.org
X-Gm-Message-State: AB4q+uHRjYUTcXzkcLQST+mrQOT+8hDX01cJy3rAK90XjunOPdIxhwyD
	rt8wq1DF462ss3Icbin0HGsjmCgyXyhR8/Igc1888pS7Xwn3asVeF4UxHd62SO4a9KErj7qphC9
	pkztlOFylEZq5pyAgtNKIZGAuJnU0lShTCOmibXxMbsFbn0R+UFF2X2CHFIVzHgtXokOS
X-Gm-Gg: AZFdTZe9dBSFG3KLLjhHPIbjQIhkgYuqpH6ZbfX5DHQxJrAuXM0q4KkD2eaZk83ZA5Q
	NVGesRzEwVPlheRgLmS430NLchzop2fDy6Z4J3Un2B3WCIprgRu1qg5MLZ/35xDwDO+isKuXMPr
	LeNK6pJad8tsvy0LlrDYKnEyErTnC82tyShQgHu6dFf9LuoT34pb8nW9rZJYPui4KgYAaJzWsx5
	DiMb/OD+IqWyaqoCPQDehMZ0KNtYj8qUgkJhpHU24I7ny7Qa5Vuz4KNoAzVw4XxH+IjMPu5sent
	Lj/68u5sizgfgrps2xyBYPZ9B52hddPiEMNEwOhDgOVG6C+aio9ftRzTfWAjVCWOOzSerisTy5P
	Lj+pDsa81GfDF7KY7EzCpSfXIJiA+CSspFGsoI8/Q4olOPDe4M2d1/kbr7AhDi9xqwVyjJFnZF/
	tffDVDFzGRlszG/MkhMenf0opnjCpTQPTGM10i10cSk2LxbZAwV/Amg9ZmxOR6BVu+U4mxpqE6
X-Received: by 2002:a05:622a:4818:b0:560:22c7:4247 with SMTP id d75a77b69052e-5604002f231mr6555321cf.73.1797380786451;
        Tue, 15 Dec 2026 16:26:26 -0800 (PST)
X-Received: by 2002:a05:622a:4818:b0:560:22c7:4247 with SMTP id d75a77b69052e-5604002f231mr6554981cf.73.1797380786048;
        Tue, 15 Dec 2026 16:26:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:08 +0200
Subject: [PATCH v3 01/18] dt-bindings: phy: qcom,ipq806x-usb-phy-hs:
 document the MSM8974 HS PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-msm8974-usb3-v3-1-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1467;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xoEVpfg9KpiXL4YBTeqRJKu5Qc3zvr/QAN8cmzDzBV4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqkhzHidIWl1ZuWlFykHZt47OKn6s8fS5QIw
 19dnpamQDOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHapAAKCRCLPIo+Aiko
 1YniB/4ixrkeijeJe5DYHcg/HZvjNs9l1EBS+vpF/th1w0mdx7fTr1sjIV4v2e+qmrCKfKZh0ur
 qKgogqhix0hrIyB4KcPb4J+Xg6jLJgnUe8Nm5L8Fm6U92ZDuScgKTGzeVhE3lRDzHiKmusy01lc
 L9oWo/U1mYKkH/C8e1p7J7ehiiJHq8lPMq0GVwBsXXvsflSFAPTXakEhtyV0Ti9mTDNqFuozJ5U
 y5iTP27e4dR0TBY+szz07d/45h7f9EXyHHaafBq6iPlzJcWb480GgoBUIIfllCCeNJzC6CMGOMj
 sWxnzo/Ur9KtIB9KgdYsJrKCs3po0uvf8KQkNW0rKxNh2Kks
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXy58ySd01vbRQ
 aZNXp1qFGd0hf2pnNBsvPdQRH46TUURtdiKWNws1C3aIzDE+2i6Be3Oz+8BEmPdpb3dRBCjw1av
 r8TVyoZZ8sgw++tcqaWyEvflT/bPHWJ1N+nlQp7fqCiF13KwGOuPPsoy4m98jJOG5VVPwmn9DLT
 KLCPiX/fpSl+MAoASTRE5tBGaSYGL8/Dp0VcHkzDELzNfJ1XkZJFXRB5ZexHYxxEfWEevyu6dEm
 ddfKqjkAF5+Bp1YO3VPkUUufTUTyApGOBMqwwFb2k2z2dCLIlsIhFS4Gubx8cqxc98hcgqF9Kn2
 M0Kuhfgo9as0EiIFT0g9UFd76DtoB88ywnTB9RogxgUfS8d0gb4rb6/CHYiY388RTNH+oUxi0xt
 UaFq6xvyFlS9HNEzyMCqzf8Y6JKbhKo4+ZMuehD9kD+o+S8CrEqqqI9fFWiZ2OpngE4DacOrIzl
 QZ/T310iv8BA0H+/+xQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21dab3 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=l4NzwngxL-zSgT35z_IA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX8s2r9YwgUlOk
 7ub9axVzslwQyQzWrdeJteBfoXjWnV2TRyUSn4Jgm2mJ4RLeOoQ+Ix1/mDM+S8lvzdhJDkGoSd3
 W1whxHGBQa0tOthXKgKP94YXRCYRNH8=
X-Proofpoint-ORIG-GUID: ZlyrqmUN5--8n71s5hkeWlIhf8OtjZKF
X-Proofpoint-GUID: ZlyrqmUN5--8n71s5hkeWlIhf8OtjZKF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162628_006520_A07AB55F 
X-CRM114-Status: GOOD (  11.77  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MSM8974 DWC3 wrapper contains the same generation of Synopsys 28nm
HS PHY as IPQ806x, controlled through the QSCRATCH registers, but the
binding only covers IPQ806x, leaving the MSM8974 controller to run on
bootloader-configured PHY state.

Add the qcom,msm8974-usb-phy-hs compatible.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
index 35296c588e78..de6f94997d5e 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/phy/qcom,ipq806x-usb-phy-hs.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm ipq806x usb DWC3 HS PHY CONTROLLER
+title: Qualcomm ipq806x/msm8974 usb DWC3 HS PHY CONTROLLER
 
 maintainers:
   - Ansuel Smith <ansuelsmth@gmail.com>
@@ -16,7 +16,9 @@ description:
 
 properties:
   compatible:
-    const: qcom,ipq806x-usb-phy-hs
+    enum:
+      - qcom,ipq806x-usb-phy-hs
+      - qcom,msm8974-usb-phy-hs
 
   "#phy-cells":
     const: 0

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
