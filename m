Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4228460A263B
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 12:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S2aG/CbH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m2SHZlfM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WJ1CO8zN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a7Hck0a/kasBJKRVNE5wE3/GwLVHWUmNiwu4FrKF2ak=; b=S2aG/CbHUJr9LZ4JSOWOVAIGUt
	N/ZsNEb1mM4wBWRJDEaREvdeMx1UWURkv178qrn9+DR/KL1AsWf+k52aw3E8GTKsLk944ODjcDqrd
	qUIo9knBgbhipVpxxbyFFVOG9GoPCT0QpDr9N+Ltmnh5DHUNNO3ljBvwPGIl/S6l311u9I/l3L5bg
	6nTXnv1wmPm635bUeAWWWdR74Rw7XvbDdNcK/Ik3sNpsFMw6FyxEdq4r0BWVtgrih2H02PHsaehLc
	OuqRFLvhmxPlotu1TzH+nKPX7Tps2soa5rS+l4SWh2RwfNWG6PVyIA1lfj8FcCKz0m1JJhbP7kQnW
	PuIvHwNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzre-00000000hlf-07BE;
	Fri, 11 Dec 2026 12:36:42 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzrc-00000000hkT-1PnM
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 12:36:41 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p6FL130765
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 12:36:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f56omSebSBX2Ro69afLeMTnxkhRh864Inu8Axm8G5d4=; b=m2SHZlfM9aFwIL1v
	9qUaTXfDu1VhY7wWLps3NCZDk3DlFPoZ6aXnWQa0HPMe+pb499Dl5nGJdZ9o63f0
	o2aCZHkjxiuQSWDc8Q7uGb0TJsUzaxa91uueoy1C4c2P6tAV8o4vtYsF2pEppsPz
	HQLdXU2Ubwf2XHbqOQLmP+oNqTfVs3b2s+kLmuZWFZIz5qv1H1z+byxXdpB/Txk8
	Izo375AWsTmI1nfgdWAhmIXPOenwuCHHKaJUxLo26kcSXmuuKAno37iPChnW/TFC
	inKerKQ4CE6/N3jm2T7Ib+R9j1Tm7P0LVPk5zsa1T68vKrVw/wDZDDQm7bQmJjN8
	R8WJCw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8h8xn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 12:36:39 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f053f95aadso7546625ad.2
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 04:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992599; x=1797597399; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f56omSebSBX2Ro69afLeMTnxkhRh864Inu8Axm8G5d4=;
        b=WJ1CO8zNM7fdEf1X9pD7q1KU4+BKGY3SqJdh/Y/bPCasFPPJ3kCZLTbuHz+Dd0uhN+
         Mj0xBOCuKnbXY0OIvqI4IkTtYxsJiPC2ncB5MPYW0n61VcW0ZIiCOMA1G+tFHxU5ztsh
         1rpfq25rQSwd1+UbqRfv0vffjYV3TCugW9XbKe0Avfno/BZh+07o+VV++HbejL+ThWgs
         fYyraaxEE7Ujej5VNI1pm9y79rLg2ccqoobr5LRATsd3pVbYDjKwSJ3qH3kOvxGLvoM2
         ABwdGy++uOcE1KfgWEb5IklFMjgIWaqr06NoEVmtdEYOlDbDdeDdCqkr5jmm8xcG8Upy
         nmsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992599; x=1797597399;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f56omSebSBX2Ro69afLeMTnxkhRh864Inu8Axm8G5d4=;
        b=Q5q83xYCMyMqhT9WpkN6lww0CuHhMJx59Czpc25bbsYFDS8tc7WLid382SZZ4Rm795
         pVEp3qlRUHPVlA2RHVSax0R6LDZd0jH8Xs2lwu8Pcu6aMFFPdzE/gMRNiCYYRouKU2JA
         mciJzKNPjwh80WmmlkSoU6Vpq+SOia4oThwP42/5QgRnbVd2PgSPrLFu6SzjGAwihrGU
         AL2ui3MH7k9RKIC4snHzRKU+lgDZgq5fpp5oX4JRNsHmKfbfbXKDpy74lwBM1/jCGAtl
         syc8JEq2T2JqCvE3OxSbQAi/C/AkR0OPR1svYEPpGH16C1L3HyIhDoWepXto6JVl6vyF
         +Fzg==
X-Forwarded-Encrypted: i=1; AL+hErEcjxZMABb0bHz3Blx+Jn9+3Jvj8ysKTzM92h4OquOrV4yuo1v1Xri4Kb7sjDdo6Tj6CtaHq4Fxg9U=@lists.infradead.org
X-Gm-Message-State: AB4q+uH2OwPGbEPEY6JhlKZayUC4wA92DdUTaulkl9RohloBGbHmqQWh
	BzwAj0cLGEIwx/cxs0ZpWolCDTz5p5LIimX2JEaZ/A5Z7Ff2qDxjnBTbm4ZRrKvgsY33X5wAZSe
	f+718K2dpQDdiMF84HIJ1A+hiwyHDknUwGcE/BiKuKwACcKfwLmlvEbIVbuAs/0HvYRhg
X-Gm-Gg: AZFdTZdpiGHqAn9qA+3rb30qZ54Rnx37n6XX4TmHr73GYAZLqnrcRbwZ5mMNLyoNhUg
	f2te1T4n9ndOB1DuREG1pqQcOsUap+nKyDGceGPK1yy0w+pmvZdyGWz7OfnanmjXM4Pdc1NCQRz
	PF509SZtFNo4X0kLMy6hG/ypAcTuAZ5k+cRPnwFpRqytLBYBcarDmb0LFSi4Bl1lFmAqibhfoAr
	fBJJDWORa+5ldCCARBIN6m8Q5EUWLZk3VlLZOBb9+RthSEKasyFHJojSRXDHzBNvwdjYBAazCOu
	YZudGmy4jdNO/JvJbc48k6wv7H2LKZifDVTl0Q2m/YnQIld9X+sHYc3QuYn+gDskbnMaaNxUaaV
	rACmUFzBbvaKZuVCl+QBm8t/YbrZ7yN5yEasZOiUDhhckcSNCQto9u56xANO2KQJ58JIHOodnNu
	liISOV
X-Received: by 2002:a17:902:c950:b0:2df:3b0c:a6a5 with SMTP id d9443c01a7336-2f47b58500dmr26664355ad.9.1796992599091;
        Fri, 11 Dec 2026 04:36:39 -0800 (PST)
X-Received: by 2002:a17:902:c950:b0:2df:3b0c:a6a5 with SMTP id d9443c01a7336-2f47b58500dmr26663855ad.9.1796992598516;
        Fri, 11 Dec 2026 04:36:38 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b8413sm16976125ad.75.2026.12.11.04.36.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:36:38 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 18:06:21 +0530
Subject: [PATCH v7 1/3] dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-hawi-maili-camss-v7-1-708d817d7e59@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796992585; l=1476;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=zAbaGTgyayg8/ket9Mdu4R9UyQu+YJ4Esm0QwWxMFm0=;
 b=KsFQUnAms7+qib8Oiwly2hgnTxTmpehHY6+S1RAD6T+llr6GBT8dtToVoZZuAXqTg1whEaiyX
 v0RlYs2tXr+DlixReZya5RlbjaqhMoT4N4191+TKjwXO1zHGWzlpkHR
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfXxx3akBT2Q0BP
 V2XquI5LiWvG/MCyMiEkchSj2exTlxxXYB3VyG8p4xY/MDSujIcaY+ri7BfT48FQ1rnQCTw/NKy
 9ez0MU6Z47xrmTST+lbwYLCF64D4TXQ2doqn9c6WkFN+bWgWuGfdkHMhVI93OYdvoHHYCqQJFcS
 ucz0TbAOxaRlLNdMAX5OX8JJbbuqisPZMJpUF8oG+36xfczHHYQjOawYnG2rFdcyz7j5vrjXhht
 6iNtXNPcbX2hcqpbsCp4s4A7rNk6mXfC1g/jadN6KdQ50aIR4XtDaH3WfjMEdZaS3TaZBhVqcs0
 1NHjIcsBI7qq9dzosu5YI8Ds+ggVvy8VD3NdrNCnvrQOi9r9AMLxXpMC/5WFbj2RQMtS18jE7/B
 IZFcWAOkq1bgUHWiAkhL3ylcvA9DY1U+6ovgVyuXg7a67rhg6/YGXqu9aikgpIBZp1RB0Pqltun
 9IwRHNv86oPZjUJ2JHQ==
X-Proofpoint-ORIG-GUID: jnXQ0TTcU8gtAANAb2_owgQOYtaEmfBO
X-Proofpoint-GUID: jnXQ0TTcU8gtAANAb2_owgQOYtaEmfBO
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bee57 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=LDBv8-xUAAAA:8 a=AartCDbB9JJyHY4DVtoA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=DZeXCJrVpAJBw65Qk4Ds:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfXydWu263ErFp8
 mQHLUjhvlEQ7S+OyGgcyIL9/ymZ7T5mBWEgEwjLOOMafA/Vy5fTEUfiJre1oEFuc2EzNGV5SE0d
 Vy/oONvL8drcI7vJBj94vpicSI04Amc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_043640_390199_6E8A0DEB 
X-CRM114-Status: GOOD (  10.22  )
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

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Document the Camera Control Interface (CCI) compatible for the Qualcomm
Hawi platform. Like other recent platforms it requires two clocks, so
add it to the corresponding clocks constraint as well.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
index f43623895dfa420a0ada0622e3011c4a60770962..41ae3829b569d5d253e20839df80967c16e60e72 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
@@ -27,6 +27,7 @@ properties:
       - items:
           - enum:
               - qcom,glymur-cci
+              - qcom,hawi-cci
               - qcom,kaanapali-cci
               - qcom,milos-cci
               - qcom,qcm2290-cci
@@ -138,6 +139,7 @@ allOf:
           contains:
             enum:
               - qcom,glymur-cci
+              - qcom,hawi-cci
               - qcom,kaanapali-cci
               - qcom,qcm2290-cci
               - qcom,qcs8300-cci

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
