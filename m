Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56428606D959
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 12:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZRqI7xyd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9jo3gmv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fA5H2gs7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=naytiwt3VHgeIZ3T/TiTlWfyAs11XE2SnMdPfV2nJcs=; b=ZRqI7xydF8kjGJ3K0+5ZP9fryB
	/pxcHr1Q2M644vtudQdhvO3O/WSzzUH7vX7EII+eiwc/aESaQ3f3yWsOo5+kLqVPXwAIh7dCMD8Cm
	91pHvsaBnqDot0YN2mt4YJ5FF9y2f2MqvNA+eS3W4TAduabvIMC+VSJfcOnfdo5ZBwlRz+WafxLeK
	c2CirU5gvWXQheGBkhk4e4e/Mty+sBco1bJizD2CRJRmqTiloI5vTkWtHW8ZO2b9ec4XWWNS76j0r
	pLJMXfcceBWK1+QUzKildpK+tNt2BvD+4WRXT9aGgM9b69eGUhH6BfMVKWBredT8ty9fUPGyEB4pg
	tbz6BREg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzrk-00000000hoJ-0JXN;
	Fri, 11 Dec 2026 12:36:48 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzri-00000000hne-1GMm
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 12:36:47 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pFun3882356
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 12:36:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=; b=e9jo3gmv61amWZXa
	KMU6LnavWDeoXv/m0D/OJRi3nBfEzBoMSN5Sk9S//8/ovPNXq6m8wb8+C4G4uG04
	lVXetgAYqXSm8OdeKNhzzWleAdNadNKXEuP1bCpkRNSWwhdX3iG7mu/TE919v8Pj
	8oDgH+RH6HKu9aN74RqcIhvS1SjePMCGpNg0HhUUpmSEJg++kVRbj5WyzxqUdPVS
	2w7vFRkVEsAWCHGZ/ltZkC6nmp0MOzv0hTbSMwcn2ycVdhXiDjejWh/BWYpv9ijq
	SawgYT7eUWF9HmqjpxFMJ7z9m2BpAFYRosD8QDAKVfTA1wF9vXgvSCMVRvfZu3Nu
	pd/ofg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1a3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 12:36:45 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f398eed127so12244355ad.1
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 04:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992605; x=1797597405; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=;
        b=fA5H2gs7vVnnxEeThlZMhaRS1C4Zgplierio/QNLyti85l5z/rW27NlC7DToUgTf9k
         WAzTeuLzY4Ckl7bQ1xykBvunZ3w4/VTmpwcWnsYcg4ZpRaU6mhD2EqfAPk+CerdTYuB1
         eAhP600kJ0sLozSr0YQ4WpIAAwkUCxYa9KEqJ4BaP+GLUp0GRLbdczLgEPSbm9GU3UXI
         viFoz8xDQrGDUTpwVNDfQzIWWdio/0TfjFDZTY48VyVQQudgWmeUnqG8qtxuu5t3YTBi
         XulNoqLgTG1aBUMk1ZItw6tijVaFwJ6VjQW8O81IPYXEuphENS6mNiQnpi3Pb9ZJdgkX
         4Qhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992605; x=1797597405;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=;
        b=ajOAFILPQ757GF/qY6krZZFq07wWj7K8e4HtDeU5rG4NTUPlMTCJfGvteen5rgqhfE
         bB89WpCYBGEglWpwg37d2gJ22x6Q2SlJoTzOCk/0Ni/bEOb/4MdTlzbA2K/X9/8U/4bL
         FGQks+Qy7E2psmGkUL8At/HeRmpOdYhf90+RvY55rGNopSiN5ESUk0StmTru/op4C+Ge
         YnxXFeyRdXrOml7/vSpUMpz/AnJN+NTkh4wsjsjO9/65fDniYu1xZupYSDPk8+arHZRQ
         gc6Cbw5w8BA9GxtUblFFQRF3mW9WoWB0CO4lZntE+4ZVTMjjrt5GH1cqUIEZ8dHpPxVu
         uH7g==
X-Forwarded-Encrypted: i=1; AL+hErHYqymS0hCiQxbCkk3eME2M3AKXqx1FIffrAKv+W4Zo33sKry6dXl3v7VEK9eeKAM3l10cQUlNkA2o=@lists.infradead.org
X-Gm-Message-State: AB4q+uGgOhqneagdqnEl/B9Een3NmQ0MbC725UDBqVdymd8WW2FnfkX/
	0VlLrDci2FUmO5Z+oSxFsvT/VpPMdouy4iIAfjNwohJTFhG94VLFY+13nR9UBIpc/zARoTSJr1O
	NeZsOSb++/StYj285Lfjv8R8ksvpS+cNddHVVHDd2OJkyO+xFn7FLwxDTVj7VtHmk+uWv
X-Gm-Gg: AZFdTZfRzwoMM+I/nmiaIzvMXw+2ny5MermcpxatfRhY8+HWhk/YgFv/YbJ4hO/pi82
	lZIxxh18TWCQMieM2+VNFKQaI8p91tXq9gF+/h/bBvVvos7euwtXTWfVKIeu05XjlekkaMeFN3p
	zi2A6PRFHgZcedT/dGV0Zt140vt17aSDs8UCumKNCpYLTsUktpl+yX6qykUuG94kY09ge0buA4v
	ZzDdWo12aIvxOb5hYfZOzkZ7PlDaGGGvhgush4EW+opX2DdYYOnfC1olmOCWqDiPTYu7nrWD/GZ
	Ng6GyUvB5ZAWtV3LpDepYvcgUONQzSJyq5b9UNpAc7bpFIT9wGWEwF231du0s6nbZV+/yn1seq4
	I8nrG/s5i0AW8wHbDpZXEsNxIqhTFlQqBpb9QeSdt29o6zlaepcg221JQosr2c+Ny5bmLThN0px
	+DggEz
X-Received: by 2002:a17:903:324d:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f47b58acecmr28959775ad.7.1796992605181;
        Fri, 11 Dec 2026 04:36:45 -0800 (PST)
X-Received: by 2002:a17:903:324d:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f47b58acecmr28959385ad.7.1796992604782;
        Fri, 11 Dec 2026 04:36:44 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b8413sm16976125ad.75.2026.12.11.04.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:36:44 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 18:06:22 +0530
Subject: [PATCH v7 2/3] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi
 and Maili compatibles
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-hawi-maili-camss-v7-2-708d817d7e59@oss.qualcomm.com>
References: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
In-Reply-To: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Bryan O'Donoghue <bod@kernel.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796992585; l=1496;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=cI1FVSWBk8T+I+ZVzLNGH3xNE8shXPZ8fi/s8oK1KtE=;
 b=UnbJKE7756dItPX2gFYDu77ZIzFZEFxC+KLKc9300xKb0F6fXv/tRLnw3my07hpDafHx4scaX
 +WgZSBEpXYKDjv8q4iuTiU/eUQn+GKKIHvc+TeqARDdpoPe7Jlq8fiQ
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: WswI4eNq5mmDFD84JyRCcreIwW1IIVfR
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bee5d cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=Qbo-v1IXpRF52dvEqNcA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX/Yd/ESw+yXeq
 OdECEu81laidbL+jl05Ba3ncx9RauGXTx4a2cOwJUN7R6Bhq9M4Dx+w2siEpAqqgDg6/atL4NHA
 btvXHcpN6TKCqtmnI+pljaC9SF2epk5TcGYeG99tSwSOD2yEMlG6VuRmKhPQ4SKWQSxpG5dj/++
 +QadsAgmWckTP04O8JTOj80opcfWlewTWzUex59xid6YYYco8uJI+v9DijADF+5FvNcLmu8WZlF
 S59sTwgHmBWS87gZ/InjgM12DCRYuwqRJ3tMOaidaPZJ9Es7x8BP2QFPl0ynaji/mTTA/jeOR7e
 6nmo67JkcYuNS2hveDK12LnjJLa7sHI1TxMybXPR6EtkIXe65o7YnPk+U45j88Ss2Qxfp9HSMq1
 /oJPGHjFQlVb6S2Lffx3MeiNVS9kh8dH5sTjJoiXqpGtp3AbUjMIkvlRXIpLZfbDJ8/uBKAhGgk
 PAwosWBo9V78NUq5K9A==
X-Proofpoint-ORIG-GUID: WswI4eNq5mmDFD84JyRCcreIwW1IIVfR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX0Y2iUVao781p
 qo38yZuWjiJXOZwifm2gKMomNwYkPQbDupM1+I9f0516skKzz5Pb+HlzEJA4vbNkYOMcslHd0o7
 4VdgF/9T7Ag3YpQ/bSOBuPlk8eErjU4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_043646_349457_9A6ECF3E 
X-CRM114-Status: UNSURE (   9.59  )
X-CRM114-Notice: Please train this message.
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

Hawi and Maili integrate the same CSIPHY IP as Kaanapali with an
identical register interface. Add qcom,hawi-csi2-phy and
qcom,maili-csi2-phy falling back to qcom,hawi-csi2-phy.

Co-developed-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
index 1f1e2a4993b2aff9a1519640bc4e04ca98fa4baa..6ed28e4466ed7ccc14aadea4f290c194431be1ab 100644
--- a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
@@ -17,10 +17,16 @@ description:
 properties:
   compatible:
     oneOf:
-      - const: qcom,x1e80100-csi2-phy
+      - enum:
+          - qcom,hawi-csi2-phy
+          - qcom,x1e80100-csi2-phy
       - items:
           - const: qcom,glymur-csi2-phy
           - const: qcom,x1e80100-csi2-phy
+      - items:
+          - enum:
+              - qcom,maili-csi2-phy
+          - const: qcom,hawi-csi2-phy
 
   reg:
     maxItems: 1

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
