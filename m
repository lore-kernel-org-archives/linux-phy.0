Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611B7606A680
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MJixA2vz;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IzuRDLVk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdtHC4b7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:References:
	In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c4inXAoqYSS2FVtEqKyFxddsT0wcVRcVq1DbleRLN9w=; b=MJixA2vzqOi7nhwQlSOFRQ6Bbh
	ZzeyVayo7S8cygSvdbkbBkKi9gZw+4YG52Xy8dF4dU7EmpPyyc3KOsTnd6FUdSc2aTaRZZEjuyEcr
	7KoaCVVw7i61IfjcN61g1XCyusrnfs8fZIkmE4YDwW5dM2e1Jk3/cM79rVrvc+8WRd0FjhQTMTXQR
	+rVs7o9cpYBF865kMqtjC5MndzMZ+HwjMsDkfyvdr4wXKx3YOyFoG3ss4RY62vtk+xV+3r4yjBnqX
	bIhsBSxM9bLsM/cjun9Wm4tDOj8TeeonFTpdDwFrg4pqsMRQ5d5vODVGAUSxY7OnVg9q6IxP6bH7J
	XwiGvrgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDD5-0000000CBEw-2v43;
	Wed, 23 Dec 2026 03:40:15 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD7Y-0000000C7um-1rnE
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 03:34:45 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0kSw92686615
	for <linux-phy@lists.infradead.org>; Wed, 23 Dec 2026 03:34:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=eg41LCSDPLKCVOWYBOnsAOonKN9IL9aCCGwkMK4WFzo=; b=Iz
	uRDLVkQcH0KIk7IrP3Y9CmbKXXjFywz1HPU6NRgt36wYW1WyYjUbUO7EnMpxgFTv
	zzLQpArfmMsEj01yOaKFXjhVr8QmykcEuP8JX7IhZ6lygZA+ShJhqY7ztDeTWN2/
	3Fb1BEDtTEqxokgyfd2FsTJo7hPUeMooH+LE11LYh7tSIhsgoe1ZFntIGY4QY8bj
	Hl0A5kBxJNoQO40jc6BPMHgc2kDrIXuxCPxHxEQPGpEpdVzTWRwmKxPUGlImkObp
	uxDkVEeEbaOwwr1on7pPnmaLwT2dqD92oDxk2zdjvQzNofAr8JkFrCRs2zrOZ5+S
	eINiZb4IwAI2Iw3tP/aA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp0k6r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 23 Dec 2026 03:34:30 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b0cfe694c3so20932847b3.2
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 19:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797996869; x=1798601669; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eg41LCSDPLKCVOWYBOnsAOonKN9IL9aCCGwkMK4WFzo=;
        b=MdtHC4b7KATWitjoaJPfTuO5NBrFkB3GdzfQP4WUGDOTMvwXKSiV/6x/y9/aAuRRNA
         yYNIR8w6IGZxfEZtkZkxm0IJdQOKorZUMatH7m5wEpKWjrR2MkrnbQE6DJRRG8++A+W4
         onJ07YzFSYNsBKdsWOSEX4EBRwpMuhzqlEqx/H7SQBxHdlqr/jUiQKgu+0g9xfRLyDHH
         7ANuWdxdXGWG4kdbATuvaOoJOiZEi6mB8t+kEkpW/ZdGfQKYLyD/x1dvH9nWjY67QhOu
         UBXmD2QXzEr7E59e1j8dhfFbh3WuiN/4daCs4Jlog818RM5lUn8xxlpgHKn9ylIB+dnA
         +RXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996869; x=1798601669;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eg41LCSDPLKCVOWYBOnsAOonKN9IL9aCCGwkMK4WFzo=;
        b=YIMbfQ3AC4S5uAsMIv+JOtuDwOeAKHdlfm2uuYnkngZ5p2Vh+Aw2c7AG81QFKMsi+P
         awB7hr/JpGJh2X6Flo3n6/mP1iLrdYtna0ddOgqd4MxNyXnhVbPiFsfeESXEMHobltNK
         Fg133Nkvr0D9AbOI/PtoTsXvO0vd3cjdKygcvrdBu4Punw3KudL1au3ZgzshRjVIbXTY
         YUxUuWLViUEwwuMABVGwmlRz7CJWuvFkdFimDF9RF/UtGdeScgjnJsV0FA+wAl+mSSnY
         gHdKlr4SHlJdiRSaBpyleLONFk78KkE9cpm0xAC4AwKru1wOLlJgL/Z5np+6MKv5jpPs
         WsIw==
X-Forwarded-Encrypted: i=1; AL+hErGmUjQZHzbQ1Iee8niPByuwytX0LIEk/3CC1P1MFurWvDv3qemlFuEYn3V8eICN8TnySD1PN/oHpQE=@lists.infradead.org
X-Gm-Message-State: AB4q+uF4yvbHt/WU9PKdl/GjpCJF+mfNCQiO6dIIsgECNEJ5DuQzxGg7
	SQ393uAa29iYuEbnYFsGLm7t74dIMkvFxXMglPpUYnd61LpFyb2HOfMbJmrVoBht+cMpEMRGhjo
	a1sa7LkvI6c+QmEuCITTbXXZLCwy9TOyQDKcjeIhbxextonXZVRXusG5UmKK2qJTjMVwX
X-Gm-Gg: AZFdTZdIkhG8Ck8mtcqoKAjwQsjpPuA2o3H6pbxN+jKkjOmRfFgnRlqXi+8BEIvMBnF
	UDYnHZF8qjRTbJoDKqOH26jyszCZEKbzZfQ2UqifT58SQDeS2N80W9t7ozY8se0Uil3UNvzlUy7
	aJFDmXw6xit24UyD9XU6CnTjd6KdIYAGJizASASK8j0kANmw25PapMnKb4D8U69aeQr9CggsMNr
	zDi/FWf5aIuG/NNfbnwGugwPX60nlarhJGyh+GvXSLM0yyAKAzyUndjs115/5oXPeCGcyaKsUyy
	6ApF7wMp5q3Eir3iKNjWyONel4fHSWS/vG/T453tHXkTleeoj5Qc25SczA2PzxL98reurF4Rg0e
	hrVeZI5ag+imxOBcKnfqOwvYBKRrSIyRUz4Pe4n6jxKb5rdmiP/MoSbwp25alhaQMoZsSMrTYhj
	cQcNOi8O18CQEsSKt6nneNEcqo/JxYQ/rRRAZ8J8i5QWXxUqQJkIQkhHg=
X-Received: by 2002:a05:690e:1488:b0:682:1d76:e858 with SMTP id 956f58d0204a3-6821d76f48amr721232d50.74.1797996869288;
        Tue, 22 Dec 2026 19:34:29 -0800 (PST)
X-Received: by 2002:a05:690e:1488:b0:682:1d76:e858 with SMTP id 956f58d0204a3-6821d76f48amr721220d50.74.1797996868769;
        Tue, 22 Dec 2026 19:34:28 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94a5ff0sm5012461d50.4.2026.12.22.19.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:34:28 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 0/3] phy: qcom: qmp-pcie: Add vdda-qref supply for Nord PCIe PHY
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:34:27 -0500
Message-ID: <179799686729.33362.13800699289377438563@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b4146 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=v90EuWOTxZkzZNTN5RMA:9
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-GUID: HPWTD3MBfrVTX2C5rTdEAalIqIbPo2vR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxMSBTYWx0ZWRfXyarF4KQoP4/3
 iDqhSP9p3fUCQJxN8kiUhYtwJUGrtXUVaqgXGWalC3BlFdGGf0Yar6GKKVR+ZgkXJ74h9if1iux
 8KAuYfAfMAbFFdhC+J2wlNvijnRlS7Y=
X-Proofpoint-ORIG-GUID: HPWTD3MBfrVTX2C5rTdEAalIqIbPo2vR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxMSBTYWx0ZWRfX0lKVjbXCUsc6
 yC3T0AXhCfRwd2qYEeSMEXMwG84rIfAXrV+NIS6BlMPkW4fB17TjV17eXjejFUSY37E4nbU029V
 J2w20jr9N93nw7zt+lqVy4QCpFA5I+qeeId0nhTo18YQ6/uuu4J3voKSSRBJG4lnPvqIzpOZCPl
 LeXQ4cMv1wcivt9kg46T82KiHUrNwvvSwmDhFVOUGcRWm1xoetKmvedw2gazSvEKIaSq+llh5N2
 0/RP97joYIJiXaWlNDjcK2+0CnkOpSCXxtCBe3xp8/YXKd0xOQG5SAknHhz2OHE2VuUP6QEpj5Z
 H7BrH7XBc2K6a6ti9pGEKGCUuuCOWeRQEhs3YJyDR4fBltGZx3EYBUlTnn1qY6/Lk/nqzzz50Ie
 MFcz2R39TYTgiptGq1VRd2N3u5fmK/MQm6IjoK9Jtm0iP78OQKl6X+P1zOH9EbnOwn3WbUVZRoY
 l+cjIGcmxysn51RyU9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_01,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_193432_653468_26A7150C 
X-CRM114-Status: GOOD (  10.01  )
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 02:21:16PM +0530, Hariharan Sreedhar wrote:

[...]

>   separate from the per-port PHY and PLL supplies. The supply is currently
>   neither described nor voted for, so the refclk is generated only if the
>   bootloader happened to leave QREF powered.

This missing vote also breaks s2idle on the Ride Embedded board. PCIe1
to PCIe3 bring vreg_l2e_0p9 back up through vdda-pll, while PCIe0 uses
vreg_l1e_0p9 and doesn't. If PCIe0 resumes first there is no refclk and
the board hangs:

  qcom-qmp-pcie-multiphy 1b00000.phy: PHY power on timed-out (port_a): -110
  qcom-pcie 1b80000.pci: PM: failed to resume noirq: error -110

Resume order follows probe order, so not every boot hits this. The other
posted fix ("Fix missing shared vdda-phy-a/vdda-pll-a votes on Nord")
doesn't help here.

I tested patches 2 and 3 on next-20261221 on top of that fix, with PCIe0
forced to resume first. Without patch 3 the first suspend hangs (4 of 4
boots on two boards); with it, 4 of 4 resume.

Krzysztof noted the supply is in the wrong place. Nord already has
TCSR_PCIE_CLKREF_EN in its TCSR clock controller, so it could go there
like the QREF supplies in qcom,glymur-tcsr.yaml. Happy to run the same
test on v2.

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
