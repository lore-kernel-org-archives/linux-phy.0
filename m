Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1072606A321
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 05:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5EGlMr2W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxc7VyFv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hAmuhakE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U4n8bfSNJPlwfUONNLeLa1LJDtMeuO7Pe2YNzDYNRO8=; b=5EGlMr2WFXMnHsp76vyrdPRpGx
	jvwezcqpVjPz7uqFH/sEWgMU+lCJtBM42KoIirqA3ZbNCgGwBraFoRvA2lqith46rwT6uvXZWx+1L
	6RG/OLHIQqKc09+raXRRXrVUvmIpNtCdSs63Y3A+GPwYw7c1KF93VZPmmUJMmAotJIFBYec7WW3bL
	o2veTw5fV91f1OzOip1CuRLVXkrVVcG5iLkOXuo0yJRBM/26gyUNN9V61mwhXirLg8phAA9yCwAQm
	cgwhmcy3xWAVtiJcZMuLhTliYq/gh3LcOHZ9dzeCDOQ+xNsO98VbQGZBANx57q+PnuMtz7UAn4FhX
	+KnwbGYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQqP-00000004dQx-1xaf;
	Mon, 07 Dec 2026 05:00:57 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQq6-00000004dMa-2tjH
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 05:00:55 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746Tp6671564
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 05:00:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bTgdDDUPwoHpADo1truZWOYJaUruap6Q8J0McfIhID8=; b=mxc7VyFvzWAmnB/t
	NSkE2DbiIWswROSvwHFzAYmNk6Ozr5bFcWAyfK3FluoXLeVzoxu748AKtxGv/81H
	JAz1PUi3B2OBCrHM6ObScDWo5f3/EXzfwy33udHkJZWhhFYkovLFn5pLlqzUzEij
	W/sa3FiUqqvLrthQUIQ2BpXshHuDGoJ1JUJkNNiKcAcPTJuK+Kj7izob5Gi8LOFB
	tkXkvdRj3nRd2Dcro70PqIdq9DMQYnDQVKHI/9GIvr8kOG70xy6j1ZoA3OQkf2Tm
	9pxgteXPrkkK2KM+AF4jxNVhrqdmEOkwv59JBHU1f6CNJ/sj2ganYmLv89BrI5dS
	ZpO8yw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshnjd3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 05:00:36 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso2671829a91.2
        for <linux-phy@lists.infradead.org>; Sun, 06 Dec 2026 21:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619636; x=1797224436; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bTgdDDUPwoHpADo1truZWOYJaUruap6Q8J0McfIhID8=;
        b=hAmuhakED9F/BEcdvFPTcmjW24u5pcLPGwiK+vTMKO6PwISZYB51Ttc5FfWMi7xiTm
         gqbKaABhUITEhnO2w0gP/IyCD67hLMXEWfVwwVnDatFStRAnZFX06/cCR/xEdXD41Xgr
         Qti5janN4FM2vtHrx/tUbY9G/Ujq84RcNPBqQ6TZbyRx06LNeGuGmjr288X+exPs9OMx
         zl8aOqG+S6qdTP52P6uKtDHSari1/Yggpkx0NNZizB8lALtt+u79g3qoMqfXek/2rYs+
         bFjfIVzSkrBr3hTRwKW9lorYUrYB1BErK0FU7ecydynDj++LNoGYuuG66l9ACLdgJuXn
         iVYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619636; x=1797224436;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bTgdDDUPwoHpADo1truZWOYJaUruap6Q8J0McfIhID8=;
        b=fM5BcsbUEWZ+r8MYyG4gmFpk9mw5ne1pWDirE3QZ38wo87MCZV6qpmLM/vRY1uqpdz
         PV8PgWAmxWNvwhulq5xRudxrQZW/+1SogF2X/vWLaZvDqMrVhL6/ppQ7lQja60QaMN4t
         sRRXnlCZRSdpPzXk0W7d6P3tCrpvhE2+yqFqWvOIEPc8QjymebWL7VFgxAa8cLl+hEG9
         JlrR4JPjzGYhw/GQaeFVzjkmsgzzb/B9vYe0bL4pTICIkOUIE2L0XD0ARIebRo4C3gl/
         iLg55wT2XX6H3BMaSJTT48VKRP4ossSIixdjjlcF8ckSibbcnNWSgjiRGLwSQPIklIBk
         x7WQ==
X-Forwarded-Encrypted: i=1; AL+hErHR6SxTdta3ZTgWlHspBZkc7G0g7no40Qv+EvmuVb4Bu2gVNY/qjsHlWa8dblHDOMKcX9BCVc3Xjr0=@lists.infradead.org
X-Gm-Message-State: AB4q+uEOs6G/Ggf0YId2NM51PysN6E2/h7kMygjrmLcDpxILCZj9rCP6
	zNsjDveThWQIw+yxVXktRyfP22eeqBCDT/06GIePSE0i/p3tEJ/98cDAcvuirxENQeyAc9zeBhG
	cQlgSPf5tuqinf79THIfagp7tGmQa2JAj8XE1dSltmlJtpRRg8emwrTQDnxzt41hAQATc
X-Gm-Gg: AZFdTZdWC8aJsC+kb+2YxWN208+QPFcpj8uI/o5vJdEZn76CrjRM4IFs05SyOcoGCsH
	rba629mdrexI9Q3WmGWRx8cArFvVn0ije1Npj5Fj39V6qxCNbzfzswuaYe/zauV8T89Y/Vi/9w5
	bikORxajJUh6GfD3fbW2H/MDAtq7DkUFQy2qZRuEC6kCFWV1YX+uSWjjPhAaCYRSq4koniMC3Gx
	dowlg540kg5j9Ap2Z1F/19V7c3ESgwhgZLJth973Me7K8yUu5xB08USLK2jQ1zCc+ib/S4nEISE
	MZOXYBgXAR5Nbnokx80uvQxK6GnI7E1SL++UHrFHHeP5qeeB6bf6mo+Zg5ICGb5Emvuv0ylsD//
	xTtXvgv6LHbkWg+JxvNXa3o1khQuE5t3DK7lCFmD5xxCgTDbI0hyuvIUoq+ykh15ilsp08BIcWf
	POJM0awMI1mIZvskIYR+NkWtNyuafX
X-Received: by 2002:a17:90b:534f:b0:3ac:8897:7baa with SMTP id 98e67ed59e1d1-3b5e067da2bmr7359195a91.40.1796619635869;
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
X-Received: by 2002:a17:90b:534f:b0:3ac:8897:7baa with SMTP id 98e67ed59e1d1-3b5e067da2bmr7359148a91.40.1796619635357;
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm20044025a91.16.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:34 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:18 +0100
Subject: [PATCH v2 1/8] dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-1-844fad3d958d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7945;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=v1uIGRZEKL/g1PmSJNurDpT4iOUGETkcKe0Ma9HtahM=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1p2uyWdRJLqjZWiADp1yqoWLr5ujXlzaFQ4
 Ho+aEfxXXCJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9aQAKCRDBN2bmhouD
 10ZmD/9DOKSXuIektyMgJ06508smTQlfN2zECoQLMDTiRfLzZW/AdFDbN+tNrLx+C76CYRsCIXI
 dRb+MlNFcafKUnnK9J21BF6tUdYUThnO9giyOcYq2pvmUOK4c1KiGa768O6qGJ/By+vW8eb1ld6
 IlrOAdzR9qdDuG4aWF+e+WO6cGJWCqZ1m+DMNmKIplby+bzshIicZciiKdVM5Z0Ar7QrK6FVKzx
 NkdxKUvkaq/2kEQvWyRMMaTjM/gBDN79vAbRWyAAchK9IgZMm9u5U7skTgNHoDya5F/Bkhu25rs
 48ViznJ0j8jzNTV24SfoBtv7j5A8xLk4WkvR/gT2XtRU6qhqia7vFBSiX0tffwsjXxwvqBTTrnw
 D8tos5FChamrMhlP7kWR+zGWkxf1BFGk86bm+/Ms44/R4MsTHeFcaOyM2mDffcqxWCfZ1h/nWnK
 tzxuxp0D/LcmW7ebbTzdLN8d402x5FtMW/GywuCHFUaw2Bgn5b4pObqOvMjW2yOO0oTagm8DrAA
 ULd8jafFS3YOt87X8Wjg7mLQu5NaJQ5ABnr//eSRF0DXXQ7QK+23Cb84SOB4ZVexDHQhJ8YKciN
 /GSspTLhVYBeUelM5fXZzpBzBzyGMD4zplxsfU1eLVCfYGLt6Hmwfp5FJDqrc723vPjOhSpObgV
 KgEAgoP22guns0w==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX+5DxuVwAqVmr
 NJMMB/az5qFlTMUKGTovMsdgMjVaCfGTUm36f9e2aPAFGGzIAAbq1WUgGRTPy8FP5Hk4OOMmxDZ
 LYe7m3Ysg4VX3Nmv6k08e7Ys4HJZK34=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX7lm0GT7Att+a
 lkRLnmoPGDWlfs95so4MU5B/4sxnSRIQ0pTy8FhBUHvXceEqDIcUxrZMpXQatoPqtCMneX0Qang
 mdpFjd0ZjwxdddJeh/Dp+En1XxndSnurbLcOenoypXWg2qb5PmAgy/OWl5M3wHbh6z8743HeCUD
 4d6czw9CzLv/ZKBqGRTGbUr7kT2OX6sigy0sHXnBoN0uR3KAIR74XJSqAkd9AO5ZnIxE7Zm5diu
 NmJlw9nn0mAIyQVoePwUcHAoz/5ghaiPE5Tn5UwhDzbkh2c+TKPBhReSEuT/FMGPs+uwQDvagza
 rtN7ibyrvfVGIG5wIlTd7ZRLPBLA+kbWN7aaI0hu1Qt8MsVn1JCyFmg6XOKrSzezBrtBqW6O2Bc
 Rgwg3jrw5R4ZXygg+MKoOpurufWeuee/mp7xeOUP9Ynw50SftGDF9IJp2XbVd8DDQJGQubRsyFE
 FOQ60s++xr66fM4U1IA==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b163d74 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=U2XnKTW_qBCVAJQLEIUA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: xReTl9ecicPns9nTIQOABOavhTNl3qgG
X-Proofpoint-GUID: xReTl9ecicPns9nTIQOABOavhTNl3qgG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_210040_269192_F802B48F 
X-CRM114-Status: GOOD (  15.56  )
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

Qualcomm Eliza SoC comes with HDMI IP block, built on top of one
previously present in MSM8998.  There are just a few differences in
hardware, mostly about handling clock reparenting, but more notable the
old binding looked incomplete, thus devices could not be considered
compatible.  The QFPROM MMIO space is not really part of HDMI, thus do
not include it in the new device support.

Document also VDD IO supply, which is providing power to external 5V
elements, like HPD pull ups.  This is not a suuply for internal HDMI
elements, thus it is valid for older variants as well.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../devicetree/bindings/display/msm/hdmi.yaml      | 67 ++++++++++++++-
 .../bindings/display/msm/qcom,eliza-mdss.yaml      | 96 +++++++++++++++++++++-
 2 files changed, 158 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/hdmi.yaml b/Documentation/devicetree/bindings/display/msm/hdmi.yaml
index 02d27ccad024..9042d093469f 100644
--- a/Documentation/devicetree/bindings/display/msm/hdmi.yaml
+++ b/Documentation/devicetree/bindings/display/msm/hdmi.yaml
@@ -20,6 +20,7 @@ properties:
       - qcom,hdmi-tx-8994
       - qcom,hdmi-tx-8996
       - qcom,hdmi-tx-8998
+      - qcom,eliza-hdmi-tx
 
   clocks:
     minItems: 1
@@ -35,10 +36,7 @@ properties:
 
   reg-names:
     minItems: 1
-    items:
-      - const: core_physical
-      - const: qfprom_physical
-      - const: hdcp_physical
+    maxItems: 3
 
   interrupts:
     maxItems: 1
@@ -62,10 +60,21 @@ properties:
   core-vcc-supply:
     description: phandle to VCC supply regulator
 
+  vddio-supply:
+    description: IO (e.g. HPD) supply
+
   hpd-gpios:
     maxItems: 1
     description: hpd pin
 
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  power-domains:
+    maxItems: 1
+
   '#sound-dai-cells':
     const: 1
 
@@ -113,6 +122,12 @@ allOf:
             - const: core
             - const: master_iface
             - const: slave_iface
+        reg-names:
+          minItems: 1
+          items:
+            - const: core_physical
+            - const: qfprom_physical
+            - const: hdcp_physical
         core-vcc-supply: false
 
   - if:
@@ -136,6 +151,12 @@ allOf:
             - const: core
             - const: alt_iface
             - const: extp
+        reg-names:
+          minItems: 1
+          items:
+            - const: core_physical
+            - const: qfprom_physical
+            - const: hdcp_physical
         hdmi-mux-supply: false
 
   - if:
@@ -159,6 +180,44 @@ allOf:
             - const: bus
             - const: mnoc
             - const: iface_mmss
+        reg-names:
+          minItems: 1
+          items:
+            - const: core_physical
+            - const: qfprom_physical
+            - const: hdcp_physical
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,eliza-hdmi-tx
+    then:
+      properties:
+        clocks:
+          minItems: 6
+          maxItems: 6
+        clock-names:
+          items:
+            - const: iface
+            - const: core
+            - const: extp
+            - const: phy_iface
+            - const: pll
+            - const: pixel_src
+        reg:
+          minItems: 2
+          maxItems: 2
+        reg-names:
+          items:
+            - const: core_physical
+            - const: hdcp_physical
+        hdmi-mux-supply: false
+
+      required:
+        - core-vcc-supply
+        - core-vdda-supply
 
 additionalProperties: false
 
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
index bd4ba91a171f..089bc139c395 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
@@ -63,13 +63,22 @@ patternProperties:
         contains:
           const: qcom,eliza-dsi-ctrl
 
+  "^hdmi@[0-9a-f]+$":
+    type: object
+    additionalProperties: true
+    properties:
+      compatible:
+        const: qcom,eliza-hdmi-tx
+
   "^phy@[0-9a-f]+$":
     type: object
     additionalProperties: true
     properties:
       compatible:
         contains:
-          const: qcom,eliza-dsi-phy-4nm
+          enum:
+            - qcom,eliza-dsi-phy-4nm
+            - qcom,eliza-hdmi-phy
 
 required:
   - compatible
@@ -79,6 +88,7 @@ unevaluatedProperties: false
 examples:
   - |
     #include <dt-bindings/clock/qcom,dsi-phy-28nm.h>
+    #include <dt-bindings/clock/qcom,eliza-tcsr.h>
     #include <dt-bindings/clock/qcom,rpmh.h>
     #include <dt-bindings/interconnect/qcom,icc.h>
     #include <dt-bindings/interrupt-controller/arm-gic.h>
@@ -405,6 +415,90 @@ examples:
             vdds-supply = <&vreg_l2b>;
         };
 
+        hdmi@aea0000 {
+            compatible = "qcom,eliza-hdmi-tx";
+            reg = <0x0aea0000 0x1000>,
+                  <0x0aee0000 0x1000>;
+            reg-names = "core_physical",
+                        "hdcp_physical";
+
+            interrupts-extended = <&mdss 8>;
+
+            clocks = <&disp_cc_mdss_hdmi_ahbm_clk>,
+                     <&disp_cc_mdss_hdmi_app_clk>,
+                     <&disp_cc_mdss_hdmi_pclk_clk>,
+                     <&disp_cc_mdss_hdmi_intf_clk>,
+                     <&mdss_hdmi_phy>,
+                     <&disp_cc_mdss_hdmi_pclk_clk_src>;
+            clock-names = "iface",
+                          "core",
+                          "extp",
+                          "phy_iface",
+                          "pll",
+                          "pixel_src";
+
+            operating-points-v2 = <&mdss_hdmi_opp_table>;
+
+            phys = <&mdss_hdmi_phy>;
+            power-domains = <&rpmhpd RPMHPD_CX>;
+            #sound-dai-cells = <1>;
+
+            core-vcc-supply = <&vreg_l2b>;
+            core-vdda-supply = <&vreg_l4b>;
+            vddio-supply = <&hdmi_5p0_reg>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    mdss_hdmi_in: endpoint {
+                        remote-endpoint = <&dpu_intf4_out>;
+                    };
+                };
+
+                port@1 {
+                    reg = <1>;
+
+                    mdss_hdmi_out: endpoint {
+                        remote-endpoint = <&hdmi_0_connector_in>;
+                    };
+                };
+            };
+
+            mdss_hdmi_opp_table: opp-table {
+                compatible = "operating-points-v2";
+
+                opp-150000000 {
+                    opp-hz = /bits/ 64 <150000000>;
+                    required-opps = <&rpmhpd_opp_low_svs_d1>;
+                };
+
+                opp-300000000 {
+                    opp-hz = /bits/ 64 <300000000>;
+                    required-opps = <&rpmhpd_opp_svs>;
+                };
+            };
+        };
+
+        mdss_hdmi_phy: phy@aea1000 {
+            compatible = "qcom,eliza-hdmi-phy";
+            reg = <0x0aea1000 0x1000>;
+
+            #clock-cells = <0>;
+            clocks = <&disp_cc_mdss_ahb_clk>,
+                     <&tcsr TCSR_HDMI_CLKREF_EN>,
+                     <&bi_tcxo_div2>;
+            clock-names = "iface",
+                          "ref",
+                          "xo";
+
+            #phy-cells = <0>;
+            power-domains = <&rpmhpd RPMHPD_CX>;
+        };
+
         displayport-controller@af54000 {
             compatible = "qcom,eliza-dp", "qcom,sm8650-dp";
             reg = <0x0af54000 0x200>,

-- 
2.53.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
