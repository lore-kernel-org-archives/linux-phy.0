Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40AEF606A68E
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dLNN6K6r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=pfbepwIm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V25VobEG;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MVY5JzbO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=htdswdM+8dzdjpPV7wRew136/yJyhSN67n6MabBvcIk=; b=dLNN6K6rC49rIRIzZ6RAIJDMwM
	z087JZAMs/bppPkUjlprLaNqcM9CuaBxnNQCjCE9XHOUL15TlburrXUHDtQzjyvqShQvys6h3D5p3
	TbvlGUzXoc2Vl+6t2lIwej2m/s4/A8Bx8KIA1d32WO6gOxzBAjCM5dm1R+pKGoLQeHlF1OkbhO0LJ
	5tM0roY5D9I+4MAyURaI8EXu9yPGWpeT+ZyJfuiT83auELJEeigcsUzpzDcjCVWE0Rq+4FW8lnDC2
	gV4EdTSgIEu2t2ghxEzM1+NeqC1VtSUzygSgdpobF7exNl6L5BqVx45Nd7qv1MQclVUxWNfp+QD/K
	pbpJg8yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFr9-0000000BpXy-449J;
	Wed, 09 Dec 2026 11:29:07 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFr6-0000000BpU8-1S9L
	for linux-phy@bombadil.infradead.org;
	Wed, 09 Dec 2026 11:29:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=dlRfmKDGCPdVnHeJlo9LGjwffLTrF5EJzsHIIJWqiYc=; b=pfbepwImLMzDf1mr9fttEEjV+a
	u2EZXy+GMEyxKh5DoEe9nqFrOoi+bew2TR66vyFLnKKHaGyaLsZZC5+2sdYIA7Ws5hDRHtDpuenAg
	AG2IfUQm2HfoCnwSOjSAkTZHfBQtfXvaZ+af31ZW7cZNEhSC2JU+yp+ahexU2bDXJIL5YdWQveY/g
	OjsluzCstDBFfUiDnYFZxcaRNLVPrl6PXJNiG4TTxIzgMHwZ3Z3eLWRR4iqkc9kQO9JaTPLee5kxc
	SgSCux/bJmPd2hPIrgx6VQ44LwQSreKx3YlBUD936KX4OHYZQJvm9wUYvY+aapG+jSrxLqZObB3OD
	U8ZX6rhQ==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFqu-00000000dXp-48Gw
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:29:01 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AShjv3722183
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 11:28:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dlRfmKDGCPdVnHeJlo9LGjwffLTrF5EJzsHIIJWqiYc=; b=V25VobEGIvIZMyd0
	biiFY3I+7nzkewXhb6KyluEpTP7UmtK8LzDHYtkKxyDNDasJT6TISr+xuwaq+N+8
	yHnuE6zBcc6klR7i3v6Oz+db1dj91XlQnnNapsbY+67ZKpU+mZX/cApWdv+ASnQh
	AwZNslk4kIOkTs9sO/JaIua/rynSEa0W8OIN3+D08DlgMPymnCK05OUy1pYk6fz4
	xVQrwapfnAxTf7ZxH4UvodRaQuKHJiyU71UHbYZd47M6HEauAQcPCLEYAvkyC6sI
	vv+maZP23I6xAkZciEE1XHOskJRXA4gsYdnaa+OVVJP6rkes6uHqCOGyBZ6Bl/fW
	+xzTHA==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf234yh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 11:28:50 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4eb0b989f0eso987478b6e.0
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 03:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815730; x=1797420530; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlRfmKDGCPdVnHeJlo9LGjwffLTrF5EJzsHIIJWqiYc=;
        b=MVY5JzbOVZ+LuOKbgbIcrdjh94GSWPO+xAVUk75xxUAxmBdv7MvMCmTaeXYLgEWrQo
         Aovu1XyBE4Xewo1CywxlM8qYqM5Yo+qqeBOFvUw17RoQ7ItrDZZAfSR5hEUPy8n/PlPx
         rKiv5j11VZq8KOkAYI6NR7AduI0Xm/MedVzKzBrh4xtuDqAJlU2eyH5YKidRZ8gs4ppH
         6WN/6N77RUVnvRb4CStTMhDx+KIvJFqlIHYxndm2ISdcIO3pZjnZn48DPRGrej5eE3aR
         AebyW4a5ZDNqcusmXIxBmNH9/qLyCJCnxNAGYUuHgN5mAeprvkflhzSSGsvnJpuQ4TG2
         P4zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815730; x=1797420530;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dlRfmKDGCPdVnHeJlo9LGjwffLTrF5EJzsHIIJWqiYc=;
        b=TUCYKqMdAPyVApcjscg6MturahHpI2mvBYpuxr3Td4pdMtHYe0xGtSEKpq+XTOV4+P
         Y/OII9ND1zcB8pq+CtbBPVxpRX8jgAUI4Cj012rTQLT4KerYyFEHgX5mVdWa+TTcvXn5
         VMO/9Fak7aP7RA/qYAAPdO44hqYz1I3GTG31IL1iJIeVHfrlZBJpgetMDQq90f/zjlE1
         9Mrn+08wbqf7eJbNiyQ7kP6PjOKrolqIw1t82Vze13ZRK8ktZSdXt3me5H0Rjjk5OeGt
         sKMH/AgeXZT8zKxdrMIcaXVK9cladRV4+oauM75GrLUoGUUDjsb9DmQIWpcwNoAEeLrO
         5Y8A==
X-Forwarded-Encrypted: i=1; AL+hErEBbhVuzpVUmMlDXNM4+T9l44eKby9hN++jm3T354R4Ir/X6ib7l0P26iRWujAEhpGxRLSaeVI55fk=@lists.infradead.org
X-Gm-Message-State: APuU4Z9IQnLm1NchzAbUqCKShAaHBwjucRkK2a20LsW28+RlfOJcTZW4
	dxs6LTUMZFQvi4NpBbgHOOF84DENUtQ70a/sXR8s9yUummF2PKAiGNzY1oDj58arsmPtCRi5njC
	eo8gdzxeQ51IR42uAmD6Xqn9rPr65ifziJrEgmKBTJCz00lNmnQi6UFyPKcGFXg8o9vdL
X-Gm-Gg: AZFdTZcz0J/4ejPG7XmC3aK2UZNR1wPYDgsB20YlcsaJYYHyNsMGluS8qtU4TJvbWyI
	2gOyhgdWwMQGNrwCk+CFFSfjwCZ944EnnEVbg7gZD5+0N1jEzgOKihuU+IpIIrX10sEdKcqs+AJ
	O92EZISwhkGtWo4eKGQQJhtkIUsNdV4EcXE0LKUb4G6u4WFUpyuS0cZ2Hlv4LhzpTixcTGD3rnh
	Yr74QFWpOes5K37G0IjJHmW3HCS6ZAy2i+CuxT98Tb/u1MDjmd8HZzeWbdHam7qwpDHp4WH7dtx
	bdw3yhCzzHvvyZy7D7r73pby1+OiKl5avwp1u7Q6mV+cS2wnp4WgpPzQz/hufkrjeHPEnU4zcPA
	TfvwRC6oqVS8AUYc5KLbRC3IODPynyNVt3LLVvuERybQ1W/EMovj9CGw6Ug84OqrDxcZwUYhTnO
	H9lPiILTb0mV3EZHvGM8F2
X-Received: by 2002:a05:6808:11d0:b0:55b:fc1e:bcdd with SMTP id 5614622812f47-57f93f2e6bemr1265695b6e.14.1796815730058;
        Wed, 09 Dec 2026 03:28:50 -0800 (PST)
X-Received: by 2002:a05:6808:11d0:b0:55b:fc1e:bcdd with SMTP id 5614622812f47-57f93f2e6bemr1265678b6e.14.1796815729655;
        Wed, 09 Dec 2026 03:28:49 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc28c3sm1412365b6e.1.2026.12.09.03.28.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:49 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 03:28:37 -0800
Subject: [PATCH v3 4/5] arm64: dts: qcom: monaco: Add vdda-qref and
 vdda-refgen* supplies for PCIe PHYs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-8300_8775_refgen_1208-v3-4-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Qiang Yu <qiang.yu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796815721; l=4109;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=97/IJWc27RWTUQb3ZSwUWdnAIw4F6xfEegxEXbQIhHs=;
 b=iQ3D8OrYTB8lScvA0rJqg0HkYxiki0beBQ1GW2QVCHm6CFPPFRgF28CUqfIT/mrRfh89BOV6u
 mN3CDdQ0ryfCBfRecV0X8UkEXXOMUWficgVrt8Ala0X8MFHx03n1NJs
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-GUID: ue-liIq_INOE69vmTyz-KglmfxC2xTnV
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b193b72 cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=tj1cTMSA02BOwUa1KLUA:9 a=QEXdDO2ut3YA:10
 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-ORIG-GUID: ue-liIq_INOE69vmTyz-KglmfxC2xTnV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfXz4VfkYKpXxbe
 GQjK1dI6D8WtK1JvSUaoLmN75btk2msSKNjGhamqUvABjEW4Vlo/rOqJz31IMcU45A/r0CbRUbl
 SMGt4rICzsHFppcDjG+ncQXYJ3X1pAFWw9peZD6jGBSnAj7OHXzcY3cHKEgxJ1ZDOzruLsw9DV/
 ndU/AdMmvGa1g13/ohBiJMm5Gv5iktyp//WeE+ffhZUXvrAUcOLzm1hG00PUEISj4q8gN3RN3hR
 ayGY15NuDlgn/61oGuKIx0vlrM5vTMAiqvwTBdeHTMWa5jk6Zlt/MbIPJxGfsBCrcn0dEJdUh8j
 JlLk+/oBdYlMiumK6uIk9ovcwB/nqOKpSSgeXcEh6r4+y+FXvVDGK4/9+89CAZ3iTaQwgEbuWc1
 1rQEzMG9NHfgab8HW3ayxKe23uxUkK6VsT3QwXjBm/8XOS8ZvGPFF2sZlFnkI+Wt24c5jC2AxI6
 m5kooNNJTay2gE627Sg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX3JOtw8PHP9cy
 etnnyZt4MBghH7sqJAJuJPCJm8Nbk27gidZDHDPV/wKF1fdHh7zl4FZJ1xyS8Mi52HG/MnmsCiB
 brJxT/gUvBGd++0GFsw75ZvvffAFVhA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112853_620162_68030127 
X-CRM114-Status: GOOD (  10.95  )
X-Spam-Score: -0.9 (/)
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

From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>

The QMP PCIe PHYs on Monaco require dedicated qref and refgen voltage
supplies for stable operation. Without these supplies, the system may
occasionally crash.

Add vdda-qref-supply and vdda-refgen*-supply in the board files
(QCS8300-RIDE, Monaco-EVK, Monaco-Monza-SoM and Monaco-ac EVK).

Fixes: 33967eadb215 ("arm64: dts: qcom: qcs8300-ride: enable pcie0 interface")
Fixes: cdb613a84527 ("arm64: dts: qcom: qcs8300-ride: enable pcie1 interface")
Fixes: 41e2424651f7 ("arm64: dts: qcom: monaco-evk: Enable PCIe0 and PCIe1.")
Fixes: 146c4c718620 ("arm64: dts: qcom: monaco: Add monaco-ac EVK board")
Fixes: 5238f4e7169f ("arm64: dts: qcom: Add Monaco Monza SoM")
Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-ac-evk.dts     | 6 ++++++
 arch/arm64/boot/dts/qcom/monaco-evk.dts        | 6 ++++++
 arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi | 6 ++++++
 arch/arm64/boot/dts/qcom/qcs8300-ride.dts      | 6 ++++++
 4 files changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
index 395489c65242..e048f90cafc3 100644
--- a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
@@ -680,6 +680,9 @@ &pcie0 {
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
@@ -694,6 +697,9 @@ &pcie1 {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/monaco-evk.dts b/arch/arm64/boot/dts/qcom/monaco-evk.dts
index 539c9c80a808..317b70706415 100644
--- a/arch/arm64/boot/dts/qcom/monaco-evk.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-evk.dts
@@ -667,6 +667,9 @@ &pcie0 {
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
@@ -681,6 +684,9 @@ &pcie1 {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi b/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
index dc2ef7e5b061..2460d4f89cb2 100644
--- a/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
@@ -211,6 +211,9 @@ &pcie0 {
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
@@ -223,6 +226,9 @@ &pcie1 {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/qcs8300-ride.dts b/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
index be850a23472f..072b854e5a36 100644
--- a/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
@@ -638,6 +638,9 @@ wifi@0 {
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
@@ -657,6 +660,9 @@ &pcieport1 {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
