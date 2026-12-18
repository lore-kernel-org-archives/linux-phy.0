Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045C9606A32E
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kQPY9hq6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esUIO+fx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cPP3TAQy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m93OYt9bel6nySAlezODJ3+fWYQy8Be9JjQ+n3y/gWU=; b=kQPY9hq6uYMCJqPC1ThTQ1O+KT
	O527r6rXgIOOqnevPX+qWbqLTKjfuU+nGmWkFNA7syWnsIhZKPig3deopA5f9FZV5u2b6xvGwoXgR
	fXG0lkXC0DOccCpN4SH0KpCW+pm2t2bwv/kkG/Gw8YS8KJt65QdJVfNfRiFGR/vvNGQW1qhlP+XGi
	muSScC/h3ZpuFLhWuPfgcdxDzcRatz4MOBffYwNR5ivIHg8fqMiYpUBXpCf5yaC+orE41XVSylq0A
	8LqcbqSubzZTOwzq5KTOOKndayjXNGkuI2we3/EFszJBHxIasL0CoKwb6bbmBQySZVcn5Qq8pOPzE
	Ci+RFr2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRA7-00000001HlM-37ZT;
	Fri, 18 Dec 2026 06:09:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRA3-00000001Hjq-3H93
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:09:49 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI4A8Zr3608867
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:09:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ln2P9sLzG6YeboOlHqZ+WHu1IXs8PD3hs0LtZEjWg24=; b=esUIO+fxUPe/0nX+
	ZNcVXKM8nO1DShnVcT3X8i0KDEjSC6QRJyMv3o7naO60+miT3ocK3ZIJbSTFciR9
	lIGh+AvvDyR4fLol1g/QandAU5hm6ppsOcHyfSTfex3rV1x/fOddwTmTc/Kn9r3t
	6ibig+F9F08tEt8G7u4NaszMWx+pd7hLzhuMuz8E9P5g4Ubu8j2A98HITvLHquf8
	u6KWdGiqmB1zpqOCnpFDafRO9uWYpu1UHsiJguVhIuTrCz0I15xzWGKW7XMn68/b
	0wLQNmUD/XTuvZKIB3EhdqFXXHJM1VBwL2jLBRJIjPWeX2GN6OSsTWfAqp01M5jG
	M/ibJQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp8erj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:09:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c91069873so339859885a.2
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 22:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574186; x=1798178986; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ln2P9sLzG6YeboOlHqZ+WHu1IXs8PD3hs0LtZEjWg24=;
        b=cPP3TAQyrqaGhqykciICxCkaLpNZTQqO0SPXrFROcUgtJzMI65SccN6maH2K50YrDh
         fGvbsApIME2O7iTmoc0vZoYFBhLO4HWyV+i96HIURMbD2pheudBwo9Ktg08pRjyRnWwc
         OToLipCA6kkElqv/T1F0UIGCkqguz5rdwZwgBvmdQWWGif7pdr7CkHoeX1HfSqJ2+JDz
         D1F/ULSmNxEfaj5nLzfcs83/+EQGgYklm2mgzlL5PnDDs68RjevYT+SDLVPuhQ4uJSKD
         yx9IpnuDXl+MCUeknFtiUmLSxC3GXD02+FqxPMXUgFzQNyc9SH3sk4Sn4di06FYElZnF
         7IkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574186; x=1798178986;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ln2P9sLzG6YeboOlHqZ+WHu1IXs8PD3hs0LtZEjWg24=;
        b=IOrTCZaeyiPB/A9mcagzdYU7klfWzNFOKtEGMvcaplbMRoV/QMBggk2hvGw6+1HocX
         z54aER7FDu/AEJzVoF9mNC2JZZzppCyz+8WaoSSitAa+h5b+ugNUvDIBeSGXtrCOuX26
         fyUGCzd6FZ2KYT4jiHRx1NVHA/5JGot7fr1VK4XfF5Tjz1RtgeN532glEYV9AHpUBFm6
         kYimQw/TV3iON4u/O27+5c9S0LvlFdbmlKzOE6xcQa5+468ucQU3fwOvdOwXt/pTWmpe
         z6fTV5cgVoKC+lNlVCSlPWe0gnhEwL820g077GXLrzt+EtlOsHmvrlEjX637P8wouybZ
         ttEg==
X-Forwarded-Encrypted: i=1; AL+hErFWMHp+Q+qdcaPqsCD0lizqMeEdHWhGWxTMk+D2PEUtxMBvalsL/MDJzrvE1+7N/G+JBQtnECteVB0=@lists.infradead.org
X-Gm-Message-State: AB4q+uFcViZEe61ISd+FtHWH9+5Ihlxd9cYLH/sbcjoPyuYUok8Kk0cQ
	y5U06S9hU9wZmA9ejwG/sDTExy9VC9hvJTwcGapSHkFGkxkx+1j8TGwj4m3we1MzkQLnxXa+V1y
	PgzYS0V16L6ax0cCCe1F9ZJwDjtjR/kTXEIDsjUTG5zwwmXdQRyryKXwvEfhJdm4RW5hx
X-Gm-Gg: AZFdTZf2gfWpKxFd6B/J0GesI0ASdCuWucyLpvM7/2ntLkhmhORJtRbvMou9JiVwzbU
	kMcocZAo6YncEu5YsYje8rWcW3eWH6V9GH3b9SqZg4f6jVtWcyzqrSqq/hjPmeL24BIEGxGMt4U
	0RotSSFWn+f/k8/m3jLYXJFgnljPk8r6SL2sUcnpHJy4YtjCQf5oQtpYnxtBOzm0K43usFSjn36
	SGXibJ5LmvO1yHIy9Vg0+B/F2iaKQ92qDFrEkrAT31CpzIsKrmKx53aXkxw9s1V8+oYV0QqFzLO
	igssMP2OmJJNMdWgfq7oWDmCChDl18Y+8+gUQRpPIVy7wBLzYt8oiBxsfQ6p+FisYBEN7glWi7w
	4jAhwLTlBn2Q0JuTq8qqkmDXZ9jFeHsI9H4n2X9FyEuPSczc79ohDhde6nyrdLzQdPQRdGOo6mi
	i3DTrSBmgvGn2MfjubR4Qooqt7FXH62t+ytSqD9i5lOQRGHu+z9v+g8nfiSPXc027slQwvhyMc
X-Received: by 2002:a05:620a:f0f:b0:94e:54ca:2d4d with SMTP id af79cd13be357-9504ed4ea74mr239236585a.76.1797574186004;
        Thu, 17 Dec 2026 22:09:46 -0800 (PST)
X-Received: by 2002:a05:620a:f0f:b0:94e:54ca:2d4d with SMTP id af79cd13be357-9504ed4ea74mr239231885a.76.1797574185379;
        Thu, 17 Dec 2026 22:09:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:22 +0200
Subject: [PATCH v4 01/17] dt-bindings: phy: qcom,ipq806x-usb-phy-hs:
 document the MSM8974 HS PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-msm8974-usb3-v4-1-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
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
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3111;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=KbxQ6HRurmAHTCBIREQU/ufyR6HMFHjBOnon3sG4+2w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4b0fHVOVBzHcYWh7B+zyZ5uP9Zx0k2ZiU7M
 LL4x0O1U8aJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOGwAKCRCLPIo+Aiko
 1SaDB/9zAY0cyCaBAD/tq/uPiaa6M+jsK4Bw+8IzheAwM27UZw8vGhGj9Ucv3hIAYv0agQWyV6B
 iuVxHlHtGYgqsJKBi4zKfDzt1fxMy2npys8oH0RCcOtw3ydrat7+mhEa4739PWSBtOKVxLSFydW
 xKxoSdaQHOTzRRlxP+tZvYpeHfJXTleSo49pisvvUMiBPUTrVVvROF7F5dK/WyYhMBXDiXJPtPI
 WamtXT9IhNj23F8RF7QkedQClVzPw23xzmr5LCMoJf1aJpxk6lzM4rRmDt4XdQ6k8+gFq32HbwY
 4k/xBHofmNEHaVKwwFSgzEu+vRoSqMgYM6WaoZ3JhjlFofFX
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX4KRQdFlMSxe1
 m3aHv60bljXAxTMgRGaHaMI/XHxevQWbFp0p4PVacjVBxvrHu1ik1uSkA1t4YwY4VThKTOz/ubq
 z43PHBQ8Kcm0noKTMFKMN9++Fmh5EP8=
X-Proofpoint-GUID: 9mnJ-ovb3Y4WXYSMywjqd5NmneGfmOdn
X-Proofpoint-ORIG-GUID: 9mnJ-ovb3Y4WXYSMywjqd5NmneGfmOdn
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24ce2b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=iZ_JjHW3keltplEHNkgA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX5ZoDeWBHsYgx
 x3NIqfelZ4pA8r2WxisyIivu5hvASdT5vqLTkRSrlNe9lTjoEgp5FyH1z3E2ioA+tysJkxYXORz
 AOS2SHpG5uYafcZolZJKlt4j+0io5lDR/G4gfbI2tPrp6VLxq9KY4wGOriThr0u/pK+ZC5cT4h2
 ASm/wkSY18C968Tasz64e/WuclVBDodq6plngAmgei/LUV9+zhGyXOzaHtSCfGuZrwS27A7pIYu
 /1nGdBYPu1ifyAoZVVSx8eDVAlN0rAltU8fc9a2S41xOUEdiUSHIE3WGpXM4Tk0eZ5B7CPVDOfh
 viyINUNyA0GImCGbClRBb+m7dA+lSKsc87gZCo9sxWb9ZCH2WNga0fM7AVG01vh5dhrLXHcJCEH
 ceXCZauNMBkJruIyAfVMDDV02Cq2+CN382Qgk9Y9sZArYOGH+xv6L9XxmSkzqhFSdvMnisKGjIP
 VIs7NYa/CLUD1RrV4ZQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_220947_834893_55FCE000 
X-CRM114-Status: GOOD (  13.61  )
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

The MSM8974 DWC3 wrapper contains the same generation of Synopsys 28nm
HS PHY as IPQ806x, controlled through the QSCRATCH registers, but the
binding only covers IPQ806x, leaving the MSM8974 controller to run on
bootloader-configured PHY state.

Add the qcom,msm8974-usb-phy-hs compatible. On MSM8974 the PHY is
powered from the 1.8 V and 3.3 V analog rails supplied by the PMIC and
from VDD_CX, which has to stay at the nominal corner while the PHY is
in use, so require the supplies, the power domain and its performance
state there. The IPQ806x PHY rails are not software-controlled, so do
not allow them for that SoC. The MSM8974 PHY takes the USB30 master
clock, which clocks its QSCRATCH registers, and its reference, the CXO.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/phy/qcom,ipq806x-usb-phy-hs.yaml      | 54 ++++++++++++++++++++--
 1 file changed, 49 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
index 35296c588e78..ec756777729c 100644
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
@@ -30,9 +32,19 @@ properties:
 
   clock-names:
     minItems: 1
-    items:
-      - const: ref
-      - const: xo
+    maxItems: 2
+
+  power-domains:
+    maxItems: 1
+
+  required-opps:
+    maxItems: 1
+
+  vdda1p8-supply:
+    description: 1.8 V analog supply
+
+  vdda3p3-supply:
+    description: 3.3 V analog supply
 
 required:
   - compatible
@@ -41,6 +53,38 @@ required:
   - clocks
   - clock-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: qcom,msm8974-usb-phy-hs
+    then:
+      properties:
+        clocks:
+          items:
+            - description: QSCRATCH register clock
+            - description: CXO reference clock
+        clock-names:
+          items:
+            - const: core
+            - const: ref
+      required:
+        - power-domains
+        - required-opps
+        - vdda1p8-supply
+        - vdda3p3-supply
+    else:
+      properties:
+        clock-names:
+          minItems: 1
+          items:
+            - const: ref
+            - const: xo
+        power-domains: false
+        required-opps: false
+        vdda1p8-supply: false
+        vdda3p3-supply: false
+
 additionalProperties: false
 
 examples:

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
