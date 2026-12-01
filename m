Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76119606A31A
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 19:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wAT2jknY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cDIbCNiS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kaceg6nS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tuZWn2DtH+P09kDzR9xxty2tQfouEBuSFKvz+CpaFQs=; b=wAT2jknYpYJ4rLsB13cIpxDbp+
	xJvQnaxiHPbtBAtqZMVpWbRYnTcWJrInrPwN6/iikkHm932Qat0V17CNmrQiirCxH05SzDNh5xfUb
	YiRk7gIBKJWdQnfG+Q6kJU+qsTXrkEoxvwxrMVZiVG8gyzUQdtytRzLvjF4ikHGrQ5uypKoDxeYDT
	shwslwc1fSHteyRfJZ7fBaxHn6PrIMMHImzFkgGxICKszdL2UcAhUZL04cTZ2RKMKmgx4Hfu1hFiD
	zn2TThYoif9J38lVLbiKXZjEmWNfHhgfb9XHk0HuYu7szJBIQbl+dVZW25foT+s0bs2Vej25JibmC
	o3dVWdCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYU10-00000009Hl9-0ngw;
	Tue, 01 Dec 2026 19:59:50 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYU0x-00000009HjO-2KJd
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 19:59:48 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J16v1627688
	for <linux-phy@lists.infradead.org>; Tue, 1 Dec 2026 19:59:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fuMlM7MEtvleSTXWUy1zudorKCOFhJGxu4dRaTgdaCk=; b=cDIbCNiS6dP5HmiW
	XGsHLi7AeEC/UrwdYjaJGuuGtJCMnSTGtLdEDBq2YuWzuo5j/wu421mPmq00oQjZ
	NYT1lopCc8K+c8GwVU7UlSLqQa2IlR3Be9vaNlvc6RbquAjYl9xzpQ1f+ymbYZc6
	Z665b1GKvKnnBgrYDqB/FDw2ntGKNaECD2AMjRVjnSFTlqaL3HHTB5HhtwJCXZN8
	xEPtEExfzUuRzzlSVX6HcTBv3JtwGH7uhVEKQZPRZ8F8j9qpwajV7Kw4DaQjAi8Q
	eNYeipXuCt9/8DDFv0zuwH/moY2RjkAfsdY2unYfAmzM7YMSPNnI6oIA/upHFoWD
	vNkulQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw7abgu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 19:59:46 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso17952204eec.0
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 11:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796155186; x=1796759986; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fuMlM7MEtvleSTXWUy1zudorKCOFhJGxu4dRaTgdaCk=;
        b=Kaceg6nSnq3PYY4tcyQ8NGJCo0thu1vGz3Iq4Id6hHWOZWck+yHqpSH3p25krEdwtH
         px/dBtMtzt3wxWUy2OVklN1zN6RpPSjoi/JEk8yYm8+g7rpQF7ZAhu6UEGoU7sDeBk6F
         sWA60yEflDqThtAwOz5AFDPlsImCaC5NUKo9qqEpA6v37jsKKlwWcSAUmSvs6Qa5mIhr
         ujRXkfwyuNOHFnOC7P8AhFCiEGa+yHNTx3YeHo9U7RKMEAXoF+ZKvfp0gs814LGfohgf
         ElwdtHleQQfgfaOS/Zfe+7nVNUsTQBoMmbQp9fepoxzTGIBqnH4cDE37SESHkYHjfsNn
         1DQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155186; x=1796759986;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fuMlM7MEtvleSTXWUy1zudorKCOFhJGxu4dRaTgdaCk=;
        b=0DlhY/uWPrtirCQRry4LdXEE6s0SaVLGg8fNcEX+W09sUtMJ+BXXWHWiQI8Bp4VFx4
         0UQ2ED9s4wvFGhFnspB+nB97s8RSHdInMdMsvTMm+jePu2uQZAx2/0zKCl0136GT73Ey
         eJGQixWtnlaOxkYUKbGV1xxudj779ZsDcPOLS2xDs8s1N1OohYj7287nrNpbCUuyCBCj
         yOiqlfIXNu+gwSalcdtAMIuGZxwN+SXcBgpq4AAtpVl9s/KvlkBE5SeqBRPEq3l9ueNC
         nbTW5zmzbyH+jeEwn1tpnBpyc8AwoeocY5HfcU2RiOgtBIhQ3UMYi7sVwCv7x/9HAxuq
         VcQg==
X-Forwarded-Encrypted: i=1; AL+hErEOKrjbDOpk6Z3RhDPJjxgu/0sSLln6+Y4/GxN/ssDjXwdT+H2XKaS8iW0k+7206qroicP4FXNNYgY=@lists.infradead.org
X-Gm-Message-State: APuU4Z/sz6uGq1/P0WVbO8cgh99+jvGdpeFk2MbEHTc1/kKuDiWsvvHU
	QttEH2kAgpVCXimIRCP4E/Cl03wyAYFOQ5vWKPCMcXKq45HxbFcYNAEwVAciBR+BXmyn8mfAVaL
	t/zC1rtmXQuIIXxl+73ar6soKRBkocAQkLeGxCOJXyb9SauTIEH6Hryo4KJhU6NZPh/q+
X-Gm-Gg: AZFdTZc+/PvspoZtb+mSpM/z3pbfZXckAKh1FaoJNIH6xoI/mr4zC5pRKMp7AGf7aAn
	BMIVA3piCDxUnWLv4svMQPI46FIrs6QgDWIn3UbrePZxRve6CpBTtC+0TKxiGcG5WDdNHrvh1cp
	vfXXndT9oC1Eulcv0nXMZu8EheKIvpJcqIxQsM/dPYl7xrlHLzBBANFe3GmIQCgMLho6UhAdCgB
	EGatxVi6lN4dTlzwbgvSXv5CSnBOPqieSMilqnNnhPezyO+qLiyQqkXEi6eNbx35BTMHhh0Jl12
	1GgjZpbELo6/tmbpCjBPiKTL2QjOkqa+otN69eTSyfYhmV+d1JOgWElYH6tfmeCIjOidBmi6Ywu
	DSDMWp5pKXFqIJzchXeOr0t1WUf7Wco9ER6iyonpX+yGeI5PFbu0pjivmmvPbSn5slcAfX0nxuC
	1sMEM=
X-Received: by 2002:a05:7300:b089:b0:386:9c9f:83d8 with SMTP id 5a478bee46e88-3869c9f86bbmr33111200eec.17.1796155185490;
        Tue, 01 Dec 2026 11:59:45 -0800 (PST)
X-Received: by 2002:a05:7300:b089:b0:386:9c9f:83d8 with SMTP id 5a478bee46e88-3869c9f86bbmr33111177eec.17.1796155184858;
        Tue, 01 Dec 2026 11:59:44 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm47473879eec.4.2026.12.01.11.59.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:59:44 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 01:29:11 +0530
Subject: [PATCH v2 1/5] dt-bindings: phy: qcom,sa8775p-dwmac-sgmii-phy: add
 Nord compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-nord_ethernet_serdes-v2-1-95bb41a719c7@oss.qualcomm.com>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
In-Reply-To: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796155176; l=1378;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=ofEnJXk8zVv3rkhXQ1sEjBCLQV0XcK1Qk6iT0A2oP3A=;
 b=a+b6ij9oYtuD6pfJX17TDiis7TNOFyQYz4SGqY+BNk8pfJJqqhoi6IbQoORX4i2DErVTUsS2n
 fmb7iug6+WzBNeEzkaeqOfER4VuMbJsyOQg2EAKbhyKzFxxtOixmTzl
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfXyGlsQNQAg6m7
 fFkmxYr97Jj+hb0NsmlUT9/3nwq2Sw9vkAmWj8Q8DvUQPtt0/GIzjrVFpmU/QB2FtFwjFlXGOuU
 SX9CCPaJgdcEqzV194LcgH0I77i8FxVlkbpK1hd1ZHq5kvVpMH33Leorjx7yRhqeXyho0aMgm2g
 zu2/yyxs4k80NTEBf6FZjbVSd54HbdZ1VtsudDku3nrZ5yiQ7pqgnoH2BR1IJhRllnW25AzQiCw
 4RME6DhXiT95FxX1opxXt3xKVzlZtvirBWFDgjGQmK/HM6nxISS2GHxxXNqS+qtawC0CvlSrp93
 npflMJ27wD19zFlfd79EkBG5ZFonont2eFvWgcfuByS98CaYb2HXFz+fzjB2aFsHbhcDKgrydRq
 X4gyuSmdhIyaNh/lJwxCyyujx2VryCb9K4cijwnVyGF0tvuFl5fXQ6sz7tULli6aHfw/gTn5TJf
 NBjrsJewbUAC7MnDx3g==
X-Proofpoint-ORIG-GUID: 7T7GB5nNnqBREOy9faPHDmpwTLwqb2fo
X-Proofpoint-GUID: 7T7GB5nNnqBREOy9faPHDmpwTLwqb2fo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX7Ied9gmjif5m
 Ec6omCqn1DL6WdFZmOdglRXsECwKTod2zlPy1qB8sVfnk0dXa0+ajfsYbGqfwM3cI1+091VW7Ly
 U2BhIBp6r/bLFZpDexuJbG/pYX1eRJM=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0f2732 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=rKA-vH6nIFnrNyLHaiQA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010079
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_115947_715122_E4EC8571 
X-CRM114-Status: GOOD (  13.38  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Qualcomm Nord Ethernet SerDes PHY. Its QMP v7 register offsets
differ from the QMP v5 offsets used by SA8775P, so it cannot use the
SA8775P fallback compatible.

Group the standalone compatibles into an alphabetically sorted enum.

Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
I have picked up the review tags from v1. Please let me know if you'd
like for me to drop them.
---
 .../devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
index e573abcb937d..f1dc86b2118d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
@@ -20,7 +20,9 @@ properties:
           - enum:
               - qcom,qcs8300-dwmac-sgmii-phy
           - const: qcom,sa8775p-dwmac-sgmii-phy
-      - const: qcom,sa8775p-dwmac-sgmii-phy
+      - enum:
+          - qcom,nord-dwmac-sgmii-phy
+          - qcom,sa8775p-dwmac-sgmii-phy
 
   reg:
     items:

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
