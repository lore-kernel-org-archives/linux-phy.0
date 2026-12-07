Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C031C606A31F
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 05:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JKWj2ZUi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKKZhKm2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JgUagfxF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pCIjaBbFYdiBGA4Ao0EAtl2DKKoiLsbdNrMClF7C/Aw=; b=JKWj2ZUiXpYpikYfH7felU0Q7G
	diMp2mtLHiFXssF/FonooQ11nyqKs/xdgW8DFkx+PI/5kWBtG/noE4D4tSe9RA/sN5I+aJLRpnXNN
	Y9x4UZBmBxDwKaukFSSSUBDdxj37GysdXXTCsbEHf5vuKZtXuU5q/0b7kjn33PSaqNfoDWa9FloP8
	/Qmsd5iA4DSYxVd/E3zmRMx3KG6qOPX4rNyVo0zKHxVMvHQF4mbNKOkU+XrU5Fqua8mLaTJDK+c0q
	kRftqXZ7SOuP/pR0ZssdOql6ZDeVWJogZZJ4Hja5FpxY9GV8WW+0yIY1miW/9OYBAbiS+NDHe7mwN
	Yq6bisqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQqj-00000004dW0-29tS;
	Mon, 07 Dec 2026 05:01:17 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQqI-00000004dOs-3hzL
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 05:01:02 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746waJ2575857
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 05:00:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3IuTIRjHD475rgbHMr3e3VgsKd3InWOrvdS81m/zuy8=; b=AKKZhKm2yB24GLjH
	TL1pIC3UUdIZdkl+YQ+RUzcXXX8l/ZJXGjO4iZNZC9F6wG+hcoCHQa8c4aIey9hf
	V8xCWw3Ho4WX8ukoxW3abGVIzOYSwugpWrLeXt0FlBSdK+JHngt1KN7cHyaVCuhH
	/B25ZajBNUJ/MFwm/TuXKBxXPXThclm7ZP4MtS8NMppIeEM8Vugct4hox7Wr75ox
	CTk+JP3zkv4Him5m7dzBlrxH4sJ6vvD4FMqHFBfrE0OlIuL+sPqJTx4wvm0XW4hy
	oKy6Yob7RCFj0qlauVuJ3zFsR5gsMyh0rGy5CuqmtYKykyGqQIySVYILROgsrrMS
	LombFg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc5kr0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 05:00:49 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso2814420a91.3
        for <linux-phy@lists.infradead.org>; Sun, 06 Dec 2026 21:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619649; x=1797224449; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IuTIRjHD475rgbHMr3e3VgsKd3InWOrvdS81m/zuy8=;
        b=JgUagfxFOwyL33IYbNJhAl7k16rXAgfXz3PSl+/EnFm0s5xi1bFcUWVWupGIF7kv6h
         G4SY5UmdRlfWoI3UkJPdwGj/xt1tzk3Fy5C+9W0zpZOFnjJ4J1cuqz/O6xX9q+Gpdmcg
         rbeIji5JwH8jRJ+4+y7xwqQ3Lb6wNsR7JVnPw4xei9l2l6iKndfPhjVfO54HGV8907qC
         6Q00IZTeZmW1CJgJTyN/fqqdnYhri8qLRBv+L/E37gg2NKf0HYHOhIRbeohnY1jB9yPP
         bWhuZKzo0asZSlwC3DGZ+R1ejV6pHOZ8aFaPijnuRR/NxvHVYqbYlVpKu5FQUfQv6yxO
         UyRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619649; x=1797224449;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3IuTIRjHD475rgbHMr3e3VgsKd3InWOrvdS81m/zuy8=;
        b=bXg57xliJFV+Rnd6zNcdRoagdqo72HQUgOPMJq+DdH7EXA/R+9CPzq5S7AsRNUYW/r
         lYxgwWrQqQSDzKRPlroDhGvE1LzD6J7uS9lK4P8P2LVTsft0AlHa2E6+pLNHMv6xPvsd
         sIxZWrQuOo2Y7mQDYgSubC45YeyOvUlbLFCd+LjYio8CnT0RJqSuh9H2CvXJFG7WDdJM
         pUIEarRrucvFbp94GJQmNmPpKVgEzbpQ9emUZxoXhdjtC7XQiZB7uEYd2woC+EUHkkD/
         Bi8PJd2NlWVXLyZ1jMTSo0DmFpbP3+utDYcivvwmoZRD3FAi2jeFCmW6I3JdOn2JTZUw
         sAKw==
X-Forwarded-Encrypted: i=1; AL+hErHMb7/i+e5lfezw8tu3iCvdWELbignz0iWqxuBO93RwTR2yR1wAk10gcZ02AjAwqZf4mpIZVy95JKY=@lists.infradead.org
X-Gm-Message-State: AB4q+uGqKuSDPDVUSgECVmXRykok98ZDaRWtaWziiPUtWGTLzZrtpTXq
	7KmaCu+hKxrazE/x5W1rQrbL9/5yI+iibsr7X8UAbjf6dKkr1W0H5VC3ekOxFf59f/0vzexAwt6
	EAWDzHxBCIqzJwdBNZvLFYBIqiQw6mIH6zZLivt8p7ryTdG4qwcmr3Vd+WKLmrRg7wMa4
X-Gm-Gg: AZFdTZeR5LoslSUljuZIIefcdGBOAVFoSTSK36B+92hCDlkw8ZZyWe4e2NRTryF4fa2
	qef2JdPMk69sgKE61y2GSuEe5LCJyRxG+dGwHyajK4x3ce+mHHnUdGNbQVIb7j++w6Zovgxy43W
	P9b2zKyz1Th61szUfzLkV3Lez3Sav7MWL3iYQVSuJe2IZpW0Qct7tzTx0E0ja8lKn2C2v244294
	BACHLAsrRPoGhyCRaorql6aDJPjIz1xNXII+gGEmpcq84otXsW/wn9xeTmAzK998CVogd3V+vuA
	lQUdDrz1psWUsDTd+X1StjCqVTaZDYuDM8S6Ik/dAF9K2hAnosc7FmeS2SUxmC5pegg+FtNTpxI
	ttPc2rV115N6+vxdFqVbBt4Hk5zPALAte4iJs5gq7y/j+sO4DB5QXCL97CnPXyi9s1Kdo8EfMFJ
	lywkEJ8g4gBsaJStAcV4vJf8SR+Yrc
X-Received: by 2002:a17:90b:3d88:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b5e046a36cmr8218287a91.0.1796619648809;
        Sun, 06 Dec 2026 21:00:48 -0800 (PST)
X-Received: by 2002:a17:90b:3d88:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b5e046a36cmr8218230a91.0.1796619648309;
        Sun, 06 Dec 2026 21:00:48 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168ca65bsm6563317a91.4.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:21 +0100
Subject: [PATCH v2 4/8] drm/msm/hdmi: Add support for PM OPP table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2365;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=zYRubnAELMYozriy8q4RaJAMtYOu9v/VXSi2ZIOht3g=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1sNQGm8UCa42CcgGGfdEGzpEHYrLGxV0CHl
 /Cn7k/gXDyJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9bAAKCRDBN2bmhouD
 1y1lD/0cOBiBFls1tYQRWHKqcAOjmm0y+YvDVTHWahxjVrm/Aroaj5V5PZsV9Sw0QjQMpAvPEXW
 AGyZ3DLbFdVW8MGQ9/ManHCsV+6ecvG+T0CfElzID0v37jhTxIS983vFqf9ITyJF/6l9ozgfpt4
 Z0js8I5XaJ8S3B3OZ6+fWC2VY4bpfqES+WyG44yK07TOf5pl+eOiAcAt3FaYp+qhWnW5jjbTkhe
 wO1sdkLxAdHMueKmQbMNDJxK+Iz/3xeStJ7yYhh5NWriacnVJcp4Uee0s7O7AuWIentJMNP1kKM
 uuBIb5ZY8or33aF+OeZAgaQKBlb0u16C2gOnMw3WJAtfc81SnJZROXFpofUNsNqQI7sWGpbg6bp
 UkYaH4U9uieKq4iW1en5ep0r6ZkO9csQEmYwThTPYop6S/cT0S07YRI3a2ZXWBrKZ8vxlt2WJHp
 EOLNofFRh6HE7xwZqY/htLMuUNs9ajJ6lrXWYzaQYPzOcqEXAJomK93dzkSAD/PwXHjdVxEcTxQ
 jXPU/OWgbWfdWrFcQStqtIP4Tm8V32osvnS4jrclRy0ACw8X8wOXxBiVcyk0IqybO7gFPK4JS7F
 PS78tacvlABYLCf7edbcZZJw/JrmvgGxITsgR7ZczW6iym8LMTDaQlK0vl4lFhJ7WxGrfAI8QjK
 HJFH08FvJUm5kAQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX/42w5IDFm5tc
 Ld7bGsBvJQbn8leMk3scQb+2lIgVBWZehEs2IBpsvyDWyeOhg5yklYinlV6DVg9Bu8kx4jk48Zn
 m8/g895EuSrmIfxfNebB4rctKYhKRks=
X-Proofpoint-ORIG-GUID: uIMYOvbPLCsRA3qEefzg3R6Au5bR0_Am
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX0J8OGxQUD/0o
 KnAhgoRB4B79NTKf05F2ITokKc50Xw7/tcaZ/dlIlURmSrU0vW+auf6YUW9HVZxVujBzeix3iDM
 8IN1NhdwZ9GnFhYyshhNeH2V/FhkPc+whoRWIv0c+66yfzWhoyli8CddAFW8TPMuUOxgT+xQXDK
 oTa5c/BOdDoHtuTJTkD6S3iVuO+dkOZiFC1r3GUghIa4v7AHIsN8lD06J6+bXNXm3DZtlEEdOTW
 dgu2iSS+3FHMVOQzK/aKZztt9UsAakPmdt71iA3O2cecM+unCxy9poe8y/zd1eWevzwBhM9+szG
 HhLg0xutpQeTWNT7FB9H/VtQyRkaFkRTgdMbhc9A9+pOP5p7Dx50EMDcf3nSgXLRdxebUWjlQDk
 9BJvZW5zj78qCeikg8izVvySJDbvvVj7ezCTOs4v045miqBgjS/qmlCQmK0UZDm5aAlFUZr6ty8
 nbUke3rKRYOKSTbv6ew==
X-Proofpoint-GUID: uIMYOvbPLCsRA3qEefzg3R6Au5bR0_Am
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b163d81 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=okbY6iKQDyIq8oE6p24A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_210055_481235_A2B51EC7 
X-CRM114-Status: GOOD (  16.53  )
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

Allow scaling the domain rails with PM OPP, which uses the pixclock
("extp").  This allows proper votes depending on requested HDMI pixel
rate.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/hdmi/hdmi.c        | 12 ++++++++++++
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 10 +++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
index 6c41d064b440..ca3966b17a53 100644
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
+		dev_err_probe(dev, ret, "invalid OPP table in device tree\n");
+		goto err_put_bridge;
+	}
+
 	if (!hdmi->hpd_gpiod)
 		DBG("failed to get HPD gpio");
 
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
index 760d4721b201..655ca0598eea 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/delay.h>
+#include <linux/pm_opp.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_edid.h>
 #include <drm/display/drm_hdmi_helper.h>
@@ -30,9 +31,10 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
 
 	if (hdmi->extp_clk) {
 		DBG("pixclock: %lu", hdmi->pixclock);
-		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
+
+		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
 		if (ret)
-			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
+			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);
 
 		ret = clk_prepare_enable(hdmi->extp_clk);
 		if (ret) {
@@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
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
