Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455DD606A337
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e7LjWhQf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UWtFHNSw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JFVXA/6s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K/+43zwre3Dba4uB0PyLB9q24PTaqz1OhXLzoq76rqI=; b=e7LjWhQfhvcTJ1OnM5n6k+8FH+
	OPUOF4TBhDWRHYFYSnLu+YnOfeUy98KuL9BpbClfhBR43y9q2JuWelWddrSpN/AyUebQP5BXuE3Xw
	+OckXfWEDopV2b0Atqf4I9wR/iu8rpF8455Nq4h3CH+ugBVY71igyEy1TBi+UoRiKKEmGQinczPdp
	WLXQrrtkrE+nGI/P7szO+93Mddy3/VO3aQmxsrFtoYSqgJLVu7U2vB7ZfKK0ZtEotV2c/BC0iJCCT
	5D5HZBwfU7wBZfb9rJtbpr1xqko0sj3F8uD7U2/55wKPMH1fqsfj/nsbqJfqUlY/2bbs6mDuN8mX+
	t/W+FCng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7A-0000000BFRd-3I9B;
	Tue, 15 Dec 2026 17:15:00 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW75-0000000BFQ4-2NPe
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:14:59 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGw9JZ888912
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:14:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dN+H5eI3sKYkTu+gpdtBX3kz4i/sF9udC5NG7E6USZ0=; b=UWtFHNSwjTlMZGfi
	y9lUqOFXpgkNup24Upo/UTz0onWUYwN7feqtr/pyqnNTMco/QCDz+3lFE5/XaRco
	PFqCxdEfTzBEwUYxmzcKvO1LLLLSPHtDWVsT1tNPTYHsdKsdR5e4TwXNSfn2z3TO
	40yvNhjT4ofbR1wD4q39S82qLHrXyKLmbsKRDROsrGVBsDt76aLIL95ahna9ieCB
	oFScVWSKF45j3CPFUZqXKcf7zGN3mEjt1iBuGDKB9WRF6kTWDgRBVOulvLRMpRwH
	af7CaHZNnsuZSyIcna6JbGpCHOIfXD9whWLxMh2SdQLGtwJO3fHAKAWUIAEZZnKq
	xgnZ1A==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m48axs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:14:55 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2deae0bbcso180850137.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 09:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354894; x=1797959694; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dN+H5eI3sKYkTu+gpdtBX3kz4i/sF9udC5NG7E6USZ0=;
        b=JFVXA/6sTo2GaVloNV3/IRrOfSPNhlw6jeQf6iElUOBLlcdGnHHdIFB19Qef2PeXWR
         YUP2ztyr92T6J/fwzbrSD/Jht6mNE/XCDEbtn17Gtw8ygaLPXmseBHQ/5zLzzjY4t/Jg
         MK8+2AWemOh3pLw1YXnBMXG8MP9pIYEOhvEA5JpP/e7wtdnFND8OB0Fs1T4jy0oqoP7O
         E9k6hGPEEOzQaDPSNVTw1vvvOdeMjbYeUDDxbZUS78EAlCWBFrEQS3bP67yklO6Obvv4
         KW4+2AZHVQJEUfshVsK8Z31UiqtmAOqnYJliwHJfdaWwm5M8Doy1HcWyLF0tIqoYJNa7
         SPUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354894; x=1797959694;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dN+H5eI3sKYkTu+gpdtBX3kz4i/sF9udC5NG7E6USZ0=;
        b=dJuQRW6jRrTte6X82y5pgAxbQafT+LPPf9dqrDUaVvUIA5Os37nFn3PHzj3PaonRg4
         HTAdOdJMtV4gxMkD3fUkO3ovnn++O9f78VEXfHb8JhcxqXlZdmjcDCMtyV3wCmT0bjs+
         yuuMiecpcysE2C0syiJ256NWsZYcUSKWJetrbWbcv+vgI1oGg82OWJ3H3ZiEsSCdjEjs
         8thfyeN6jCtoAZhhxxNoabC2l/oxC5V3go3c3G47maUNG9/V7ZrpJ9I5NkPdchgbz1YT
         RQFxS+1ovPio/Rj95e0y2g9JlEoh/EV6DuMf/98GrcU8YqqQDmkCVJxoQQIR6Ke6t3nO
         fXLw==
X-Forwarded-Encrypted: i=1; AL+hErEG6jfLQwi21Pyk9ZaDCB8fXQAWEG2/UZm6QLKR0JHTN4gqLla8fbYPIWMb3uJl+VirekUbWw2gq1g=@lists.infradead.org
X-Gm-Message-State: AB4q+uELVSZ8GJrJuIEb3tG3ZD6gXAMEkBOouVMy3evzbjSJwg0IL4wN
	DxBEoUWjlgvLHgEjRjqf7+3nvpp7AXA2TCKSajLUu13wtRg5x0kywJyv1J0NSXt1kmaMuVuu2e+
	7fYs54H0naucpleoZc9TVKNZURBQHRuh6Kg7JqmwA7L6AGE8Kvb+HkXKYVNNXXrl3LuC5
X-Gm-Gg: AZFdTZd0+E5Bj9brsyUCkB6fplIg7EwX5yt5kTI59wU4Oq2Fcw6CqgWXRCINOcJQnIH
	aFWjF2CbO9/+d8cvKPrKBbE1uzl9GgKk08rdr6DIfzgMWwrH1oBftF+WLXX0gDRqwphfegEQgeX
	UAEsaWPndGzhr/ALFY3T5vvPf/RZUhRKnS37Hg+ZEnk2LnBPJWkjyzo21fHoPetBMWWU2FuEhGA
	Q8BwIvNHuF2LlA68gybqFM0JInqftbjli1j97X5riMe48KjiHucnTbeMigzeVHYTzhzNPn80gkA
	gef4nY/oUjf+oxlXPUL6KOVol/1EBnlCTdl3TICNH1s7C6KtyBnQl7ZE8ybvJRvw0/Iwg8qoBjD
	emnVynPtVSHxm/564Be83TwmuvpDepz88HLWmN9I09Ci9cqRBBUnU9ReOmMwPHY+ofV38IvieSk
	0SoQ3mot7G6K9RrQd/kELfL/+h/nAOdYXbTGxfOe8L8mL3EFdStvhnLFCfbyAYA86u9/9h0JAx
X-Received: by 2002:a05:6102:1495:b0:7db:24f3:1d11 with SMTP id ada2fe7eead31-7dbd0262c85mr101793137.16.1797354894068;
        Tue, 15 Dec 2026 09:14:54 -0800 (PST)
X-Received: by 2002:a05:6102:1495:b0:7db:24f3:1d11 with SMTP id ada2fe7eead31-7dbd0262c85mr101754137.16.1797354893505;
        Tue, 15 Dec 2026 09:14:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:14:52 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:39 +0200
Subject: [PATCH v2 01/14] dt-bindings: phy: qcom,ipq806x-usb-phy-hs:
 document the MSM8974 HS PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb3-v2-1-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1467;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xoEVpfg9KpiXL4YBTeqRJKu5Qc3zvr/QAN8cmzDzBV4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWC9mp7THg3w8JiZljdv6Svs0jn3zLHMRffm
 2mUhT1TC8CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1ggAKCRCLPIo+Aiko
 1Tr/B/9V51KkA4udThS2GdNOOk0F9tU/Ad1ozp2YZQSsgk/JCzYrIbYlioL9Lneh71zTgVQbW6W
 KL7mpXMxunvEEdW8JkKClZHEeL7DtB98Es7Baot85YL5/Vxj9hCnklyFMLGcSO/6X2yCYAOop8u
 Z8yYcVCZ3fej8Cejr5QgfwfclCh7Tr9NLqKlmM3VI8rvwnRuASTom3gIS/oePs4OItIJXEow9ph
 rGvPwawATA8RLcITC+eQA0VDrgrZPhpl4O4d8KGPLdBwBmx8BT9Q1HqO+yMWOE92P6O4/Tsggfq
 1CxExiTAaNr+YxawolhVrf+AtYc4ME0HwMPzx38yFupTo7vo
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX8I0wR7v5zd9+
 A5cqdjIl4HXpn7pmR9SYhJSEn+cZYpXMpRbOBB9RwU1kYZvQ7G8oC8Mgxy1OMTAXOVMpvSw3Ygj
 t1Znmz0+TfyJXHgez1Bh7YQw7b5g67s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXxS8wkupAmYTk
 mtMEZD/1ZvpHTl2IXBDaY2fAhfSPjwme93Pv4oIg0GfiJAPbs5OoN2aRIH0n6I2oi6k8AzwUFyA
 kR0DCfSHvOYrNkzyOyqv8ybPJi1gzaS6UKtc510reZz3QfXUiL0jXyLbxw8vfGlEoCnvPxDCNqw
 0M/2ZUZ1879/QFSTq5ZevdpNHc6mYRywit+VWeXxqfGDrWijzuWrfDmhPIoW/U0EQekXSso4Vu5
 63TteHhir3hWytJdQ6yM+9xwhZvvbqdB7Yh9L4g7Vv5LH8smN+uslGucxMMSvQuoyCdigEebhIS
 GiFqVAtwYD5ZytTfhla3mFVDULadZELFPY+4gLfCySU7L2T2s2h/iz1kCbOtkirKNmmL6qeDbJ3
 yJY9wACnBnoii8NAkAndslaOboTHcgEeUrKFoNuXtCmIKc3o9SLUqaU7S4q9HKuN72qyJVc60G+
 30sOd+yTN+uxk7lUsqg==
X-Proofpoint-ORIG-GUID: ceuWj1n-wFkm1_PEWpC2Z_Ow1YiXIVTe
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b21758f cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=l4NzwngxL-zSgT35z_IA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: ceuWj1n-wFkm1_PEWpC2Z_Ow1YiXIVTe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091458_217761_03946C7B 
X-CRM114-Status: GOOD (  11.80  )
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
