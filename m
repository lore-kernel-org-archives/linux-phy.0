Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95799606A69F
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 15:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Te1UfD5G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZhGweNi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RFuuDn5K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CBkp+i2yskOU72yE3bFpv1VFsDNwmmK3JsQ3UkjwtYs=; b=Te1UfD5GjEu5SzcQE79CIVCs0F
	A4IosvatcjemBuZBbOajnOPpDAM/hLMNTaFgN86/qzJK5xtK1gnogHKfLsqKXSVy1ZasUrNPcCJ45
	6AkHmmgbDIMQl7VBMcmIVVLPC1PxWZjqrwW+P/DmwJxsmA9exyzffnaBTly1vNBfzmGuIDO7EKvb3
	HbETxOK32pmkkG4tkOID2VjUJYgCB7MJLo4Wa80aVpazzFxYz/bcl0AnCrnQWuXtcYaAj056th3px
	picXXIkW2fq50LO/QsIiUNkbxC0OouC5QOW/yKCDkNYMLW7qh9GVc+y4EK5/k8yrgcqKpQOI5FHiw
	OLJlLd3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHxR-00000000FQk-1SEN;
	Thu, 31 Dec 2026 15:20:49 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHxN-00000000FPT-3OzZ
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 15:20:46 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCg0Wx2172872
	for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 15:20:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=; b=hZhGweNidg1LOBCH
	MvsP9BHI56wJG9pW6ZOfE3XE6zUpFrA2/8/6egvO7rP1YkPG/nSjKpCiuoaBGw20
	WRxPJa0Zjieg2rJ/WhmKaDsdf6SvV1mj5CBWH0JJ+K5JaOcf5vhuix+oBkV4CGhq
	phtPx/5TWbxhjjmDP0cEt68KCTgTx/i+GDSWSiIEtr+VMMfx9bYVmYrQjW/4ny4x
	SNVT9yzYqW0+x4XM7GJHs8v6zWE+hluU02jZDmMMeqQkbQuPPOenDiN/v9dv2++h
	0jZHAdQ7/iC0XykydlNamc4P9Brezzf9hjebXfkdlmZBVM3XSB3Ne7c6aghACo8s
	3kazbw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfhujc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 15:20:45 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-953c4593936so1555298885a.0
        for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 07:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730444; x=1799335244; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=;
        b=RFuuDn5KkPDJ06JZ78iz4EeEQ/4+oG+tiXMm8Sw2QYTu/STjRxPbuHiEjHgIdDi847
         JD1HdHg1nHzYviKXafS+glGcF2amm2QBYv9mG9cisl38Byow2lNfTgu6zJkbsPxyHjV4
         Dv1qxx3BJoTdWZUEzZyKSfYeACrK38eSujU8GPitOu7P8mQ7QeOHhRGFVRs71owGnPTg
         mtWN9MCDgMgPLNsZgkY954bS/s0H4wGj+io9FUoRqC+q+BDjdKdSxFLIXBc/nHipIMbV
         S6+FWmns8DkancIDSnelou85rOxb3mW80k5dM8JBfhPMg1exNfooHmLtfbQJRXES7jzD
         Jdlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730444; x=1799335244;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLC+bmon64RhxPxluR+BwIlRNDXOheiNCB39wBLTbdc=;
        b=kIdU8U5Sc4/K/TOnPWLHaabPndV+g6hGQC52QnurIw/rSv9XBbkAQd9TntCBn/3EE1
         SYtPdPQM9k5hAWLyXB/o2+9pFutUiFmuNZ6eniuA45jG2R7Vs9b4O7n9BJA0FMxeGkUq
         fkpo9pCJfYWDSf5oufw20q7wgKB/Bfhh+ckwsfFtESH6CyS39E7X2OTos/LgvH04h+28
         WHonj701sWfohJLwXm2+kVR5OhS3vHzRpUfw1JLKOmAv/vKVUxJ9ozdUPK8zGeM5RNQV
         TPrG2/ZZz1qSCcjtGhoP2sCDOWm/oplwWwhSnchPF5qDpCRgDdPZZpMghfbBJ3eC5Ys/
         giXw==
X-Forwarded-Encrypted: i=1; AL+hErG/zVgtJwRNwsE4UziE7u0BTLYBvrQaDj6Ld/bYq1G8eHKWad0Xex/I/d0+DapmvTqM5uIP/iQjS8o=@lists.infradead.org
X-Gm-Message-State: AB4q+uHFSQen/EsO0kiQIVEe0kz/dMFelxj3uk1D8AjlDuM8vn0NlBmA
	6YFz5t4fmT9sSUz5X4/2K1uNBgG6xdWhDUp2Mt7oLWp41Oo5yKQDa1BR+0+TdbkapSbUSCwJtsz
	MMO3iJYBUm/oXLWZpcKroOR/bgcp/BZnJomUBwRau43J2Z/7JBM1ioiEuyAE7zgbfBHLK
X-Gm-Gg: AZFdTZeQb2oU+uNxxFbYE4cOXI7kj5Vh3dOSZrRdH1nw5Po1tFpL9AkfA0k4Qlz0TRI
	xW4W1UFhl3WcjHjqs8TZvbuZMPP0L/v5M1MwTLvQKZcHKnKA/tsn2S7uidwQEAw3EkJtCcsvBE5
	OWuLAxwtqoIovgzozyoWjAalsuDcKJ9/CVTqEKvH4m5F+au3Bsrctdkfewv8PrOhHTtY0V9ZVg9
	tBnksYnsy/ka9WwmB4Zg6IVUrc13NER/iUe5B/PV+I2IjTdNXfT+mYSRdvCEllLDGwFOI51CFeg
	GlUNJtEU7sn6xVcVNuVMWH067jzeIu6Kv5nAyQkk4tLwdFIsLdIYUAhz7y40p84SXnjacX8n6k5
	vso9DbZaTACA8gIKRK9qVyQvHb8ZW3zRJ6Z2wK4smuoeohrp3AzkGWBMOLbx6aEMUTaLwqOGUHN
	oBKOu7tGNhXWlBEU5htug0ZK/jDAxJhKllbx2qP7T8xCDApcJuqDad+R91fz6nmZyz0nBR30Au
X-Received: by 2002:a05:620a:170d:b0:94b:3ed7:2002 with SMTP id af79cd13be357-9562bd1d758mr5664407585a.59.1798730444229;
        Thu, 31 Dec 2026 07:20:44 -0800 (PST)
X-Received: by 2002:a05:620a:170d:b0:94b:3ed7:2002 with SMTP id af79cd13be357-9562bd1d758mr5664400485a.59.1798730443570;
        Thu, 31 Dec 2026 07:20:43 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:18 +0200
Subject: [PATCH v3 5/7] ARM: dts: qcom: msm8974: attach the CX power domain
 to the GCC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-msm8974-usb-hsic-v3-5-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1093;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Gq5qJwIu5LefEpH9l1fcEyGbtG4u4S2ksd9vc+owGTM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK86XbFgDvZEKTYxDKCXeQfWyw/KyKQYNZYU
 ai6IygJYyGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyvAAKCRCLPIo+Aiko
 1ac1B/9u0dtFM92p/GxYbuxv5GL9LQwZsc3X82a2GuKOmFReNsIG1YJduFuuk2Ej9Gh9zYNcFl/
 82wqJqkxueHikBGLO9dafkCALaPPjKOuB67iOdQcz+ZUIKnsasPewQmijYIs7HPvX5K0zdljUqb
 s3MRIFHwYpngvNPj7ZWnMSaijeIAwgnJLZWs49al6ibTSR9AclOghkxdT8O6GYUj0fnpFXs1Z8w
 UEMFhq80aus75yiTGfhrd9i4aOHJJvVQPi1uRdC2xIddTDVgbraWgoTbycIsBPG7s8bA3VptDT3
 jnKwvyztuW7utm5kubVos7RAgMknfZcuHYSx2SRQoqJsEUZG
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: AP3AQW1cMxfXfSV2Pu6O_ekIXXGAG3GE
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3672cd cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=EszvqpDiBnmCf9ad25UA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX9pTEc2Hs5e+B
 qplPtihXbWaHKJoCtRYnndjutTizTmEKTOyttfStA87idt9x+V9pQI0ytADVDXUQeFi8NxH1A3T
 uDXEs4pbtCdnQ1us3RPHkkrKB1U0h6k=
X-Proofpoint-ORIG-GUID: AP3AQW1cMxfXfSV2Pu6O_ekIXXGAG3GE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfXxcXILnosumls
 /2PoDjI5eLZRiBU0vN5FkgfaD5FtbOI8tLX0aK0OVeg4Ke1dB93ZyhUCPpJFn2EB92G0cUI5bhC
 rIcvJ6TWPNI74ERg4UodJL3br9S8vgTxYb2xVg1S2F5CvFyDEuKUYD/9Gcef43v3OagIJfzjHE1
 TP5adyJHe5KyBl5N/6h/SGnUmJKjn9s2FS1n540B00znb4b0R6gTPQ4NrM/hDXa8umwdBIyIkU5
 KQCr4G4YDdQHSv7D7yz//mPrIj8vr+zeH8f6EsQCZ3tzrEJp5gaApSh2WJd/3rggb28Kx5h5AXd
 j65OCcsDsV2ZeqnInyUCP3b6dr0y/TeJqRBp+nSmxy/aexsXNAI9TEXq3wztfHgIVXQv/mRIYDb
 kEb/qD0DaaHdJCbaLeDGAuAxqFIbdQjl/beOGEAbQtOMgKBeRMiu06l0afsZfpUltXbfv7tJFZU
 RFZ5O+R2NOI9DdrJW3A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_072045_859321_B481AB36 
X-CRM114-Status: GOOD (  12.18  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GCC power domains (GDSCs) are supplied from the VDDCX rail, but
the GCC node carries no power-domain link, so consumer votes on the
GDSCs cannot be translated into VDDCX corner requests towards the RPM.

Attach the RPM VDDCX power domain to the GCC: the genpd hierarchy then
propagates the required performance state of any GDSC consumer up to
the rail.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index 75ef02f2a675..c7854ae0f2f9 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -1201,6 +1201,7 @@ gcc: clock-controller@fc400000 {
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;
 			reg = <0xfc400000 0x4000>;
+			power-domains = <&rpmpd MSM8974_VDDCX>;
 
 			clocks = <&rpmcc RPM_SMD_XO_CLK_SRC>,
 				 <&sleep_clk>;

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
