Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E27F606A32A
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UtaWkgmw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=YZzlSAj9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bO6cBu/q;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bk8E87SV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rZPQ7gRbFpUUMxyqG2ivfu7+4qSw12Wk2G5zXgRNNZM=; b=UtaWkgmwQR90Ke0kW60KY1L7wW
	m3GNVm9yrMBw5SHcFBlU3cDPM4qHxhTIcSrnjiHAEyYxN3eWmbIcZRYe+COG1tIQcgvMDUGqOA+Pw
	Ze2ZcacswFzpEu407nblhQ/930nBf/3AudqoUw6b/mY9/TIYLQUzXOqm3hW+wsd5WiUe5ypldwEdx
	Hf0xzOmKxDE9NwNFxlpyNx9OKG2+L0632OQM7kHvSo63vl8AGgvQiKhdrx8ISs4PYZts+nCUDjRsd
	L5dLuEcueez+0zcDGwYJrYmZ//Ux2SSZc7yjnrakWwmCyuE0KOIw2izduFxt/5W5Jys4HgsC7T5eQ
	ZiKYGL+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhAM-0000000Azhz-0m2U;
	Wed, 02 Dec 2026 10:02:22 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhAK-0000000AzgX-30NG
	for linux-phy@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:02:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=fj1z94JxqSds3r0vIaXv+xtcm3CZF+MADHPaOLDAc8o=; b=YZzlSAj94uQZAhY5g0C5Yne/FL
	9tMPsjWtOUA4L3uZ3N+BdQl+pYnKbIGBuib2VOnC+OLnREMrzUDFIZ4ni2DFcBcBqIyKO+mCAzgvs
	fFDcNlrNuixWxFu+FMLD25cC+puLjDrcm8gf7PO89+6DtAc7ahNYFYzXaqZm28+co4gllG5lECBIP
	dOS6gZ9E/ob069iCEg183+gfMnNEUYFJ2AQmRhEJI6AywrcJ9aSyUoNCPocmZLQeGOyIGYmdHTBzE
	I5xfBcQtOLYIR42S2h5QzdiDQw9kQ0+RSJyJrE3Xym6BIywzrOIYD2/j2vd9ulHdBZYzQ8r4Lqa2U
	YI04qmcA==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhA5-0000000C7iv-3w5Y
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:02:10 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pLEo3193192
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:02:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fj1z94JxqSds3r0vIaXv+xtcm3CZF+MADHPaOLDAc8o=; b=bO6cBu/qiO2rJbPS
	ZMrOunPOZrWjwuVBl1AJ1LH5r2vi+DZ0RzWG2J4JGd0JWQvzNzF+O7Zk/HbYTUtQ
	4eO1nXJP1zBz2D/ICizOVR6hhAYBDR5/u+DD21aoEqnFdApMdU+ByvGobWkN1Faf
	FSqmah7Ogjw/zHywaCaaorIUHCwGcI/Hm4CbiyfqoAYxhe/dVAe0uFkPauI8dUQo
	HYfe4aBkynDXvDwIKhu9mezc8ksviFQnZLBVkQbOWGPqm0S86MgKCMGmxJXTquth
	gSCkD6i2v8R+GAigUnuVxbAzqB3IzS/a4zs51vFMkMC3v4Mc08A2Sbf/zMnvfPOc
	KYQdBw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m93123-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:02:02 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f37c94ceeso2173616185a.1
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205722; x=1796810522; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fj1z94JxqSds3r0vIaXv+xtcm3CZF+MADHPaOLDAc8o=;
        b=bk8E87SVZ0g5QMavmBu0SShC1yUAnwdpy6ZzQjNwln6KAcIEar/sG37xfsyHhwa2X7
         TeNMIvzTsZzxopD8f8xGTDWNGM0yIaVLj6fMg4SJ82PIE3n63PWYYwLOEEahTbRW2HG9
         gu8TiTbtTKZg+V3VT6/oLsGmEZ+QQ/lRXOGh7/o8ivS3TfijBvA5b3sR05xbn/9bvPFi
         BDMEQ+YH+p2rHu1KC+cw2vLrYKinZqr9oD2/553BrQgqmVmVdJfde5uZdKa2b/AckfeO
         T/w/fk7rU2cGC5rdBWqA7aGhCjDAln8AkzLYBQoiovcIKLpkQ69F3CXxIdkp3wkY87El
         3r0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205722; x=1796810522;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fj1z94JxqSds3r0vIaXv+xtcm3CZF+MADHPaOLDAc8o=;
        b=rVdsegLX7e3yd2VYSHasfqhU9XzigtvPlaU62c0pASCVwmr2xs9ZUKCyGS9uHj9jel
         08QnoEIkhPrRVj2nDWIJaJnHufZ0KyHvlSWtFF7j0A9JjFIyTclq+ZuhlX58nPLVq76d
         MkxpaES1Otvk9UfjnRJR6MGAel/fYapen3mm5GxGNmDqDpythY2vK0UJDKqOHtsbsnn6
         eJtiJIwlb8ly/D5NuFi27Eyebwb7ofMwAUwOFXqh/SWqEoKmiphO7StQrPGbbvWcAI5t
         VG3xo186Fz2otw8SDsW8ya6oZbUjbktZXGfJhgYbnAq6RfLU3wUyuokSXLefnmpA0Fpd
         uwkg==
X-Gm-Message-State: APuU4Z9Vnb8a0JdAQg6rCCbQHX6MVXRTcif9Z+Eqwj7UiXLH4ktqfb+6
	Eh4Y56aWQTRD732Gbj4DOPvC9gEKhrlwmlAuiRypV4uWzZFzku8bTUWifDCFGyMQcEBjpbG0jtA
	rE/OIyJa5IqInl/H89An5QHVaycGnJRd5r3xTYtp1OxiC0GHAlT1ZsK317b4bOoZ1pacj
X-Gm-Gg: AZFdTZftfI1ckU5dm4ccWlpylGrOSIFZk8wmmEJj//+ZaAF/y0VvEDXSuBdnxmoqFgD
	iC4b3JCGv8uIAN7gTlNZcy2lOxF5/ZziYch5JHzKV0BbX5eGYtG6eSoB4USMPh54xyNVZ+756HW
	iCzXrQFXazeK2T0CwzxWe0e2ng1y7+nxTMSaqPtMN7b0O0/GE+Sv1DRNohNLqaYS3X5s6qDtdvt
	S7dB7qom+HGjTYbkb0IdWJsFZys9XSbwPAxh6gxslciPfdCW14WMEkLz9Rii5dQ23IxjPoP3Wrv
	IKWHTN5OQgrlZd7wKe2/Q144BZEy0F8Fi4yMgwJzMq1nTbXLqDJ/qkWj8/ieJ0XOyvahdS7Kuom
	WMaT8OZkbek+k19m7q/bYab872J1bdVUNprXjqJlaqudX78XB4ZM4+bzjGrsyeUrbV8oO5ZD8rV
	DWalGzAYlBP6eR2FaQb1xB7gKJc3kovUT+yuKQ8EUjXw==
X-Received: by 2002:a05:6214:acc:b0:921:1b2d:39c5 with SMTP id 6a1803df08f44-9212e0785e2mr685334516d6.8.1796205721843;
        Wed, 02 Dec 2026 02:02:01 -0800 (PST)
X-Received: by 2002:a05:6214:acc:b0:921:1b2d:39c5 with SMTP id 6a1803df08f44-9212e0785e2mr685334006d6.8.1796205721353;
        Wed, 02 Dec 2026 02:02:01 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.01.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:00 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:47 +0800
Subject: [PATCH v8 15/23] arm64: dts: qcom: sm8750: Add camera MCLK pinctrl
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-15-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=2166;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=opL002I7FM5Ze3Bel3zEd7kxXzinmfJAolEl00WY87M=;
 b=yDlsuG0su+kNG85agKGh3be/3qw9LL9dfP6IzIZ4gLJ7LdI5shrlc4aHXZC3xhRhq+bh5J1NX
 7oz8lW88ZKMBa2xZPcdWuUAJLuL3n0zHrfE6RF1AnlI4yaJTWvAXaMP
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX1v0XWhLIZla0
 CxWBsqMx27hmEAbA0fj11NWvNvaK7/ZHe7EB1Ih8Zi/GfNzZuacU3LpGkOYX8yFkybKDZyxetAv
 S7y9HvA3TYCSF6t9ar/hZWfKDdvSrTRwWg+PEBdJMEce1rfVSvlrr8RakgypN4wJAgwk+e2S4Wa
 8wnt8SnllJ9NvWGmTsy8vyc521+zHltfBjdSS3SzshzV9qZGCnExTAdGWKgbW39bFIt+ttniWKI
 q2Ha2xJVwlXABLobAmvizm/JX8IL40pwNXiEtt8Wpqw0+1VxCL8DVYavop8Uv8BJSGnaj1Q40mq
 PpiULsyA4PwdOB+PqrOQapf7yoJyzDyhOk8/ufdvzregOItAzu3RXIMEtdB+RWTyLzAbFvro6zv
 fsT/Gvwp+/mbthIrkEk1TLZYSkdOtb+hfT+Z2IEXFgbM6gMQqISyu7BRzuic5+Mb88l3mUEnt5g
 EDHeQ17SrsgnFsUZKKA==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fec9a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=ZY3ACuDlzNLtHqm84dYA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX3oSV5DMBcYhn
 rec4Q5MG3N+hmGNxic3pX/wiNBq63hymV2F4W4kkP4CrykjxlDZVY8DruiL9DiDvftEtO8Guj/k
 pfeXmIHZoZDNPfW2gft/pfK7MZLop3M=
X-Proofpoint-ORIG-GUID: VLpgiu-rD1IX9NTqd2Bm74lV8eY-ull_
X-Proofpoint-GUID: VLpgiu-rD1IX9NTqd2Bm74lV8eY-ull_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100206_711717_1E5644CB 
X-CRM114-Status: GOOD (  12.32  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Define pinctrl definitions to enable camera master clocks on SM8750.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 56 ++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 91358e5d1406144b762176e584d14ab56bddc8a4..46622f392c7f4cbb5d4b28f673167218c42e45ce 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -4428,6 +4428,62 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 216>;
 			wakeup-parent = <&pdc>;
 
+			cam_mclk0_default: cam-mclk0-default-state {
+				pins = "gpio89";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk1_default: cam-mclk1-default-state {
+				pins = "gpio90";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk2_default: cam-mclk2-default-state {
+				pins = "gpio91";
+				function = "cam_aon_mclk2";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk3_default: cam-mclk3-default-state {
+				pins = "gpio92";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk4_default: cam-mclk4-default-state {
+				pins = "gpio93";
+				function = "cam_aon_mclk4";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk5_default: cam-mclk5-default-state {
+				pins = "gpio94";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk6_default: cam-mclk6-default-state {
+				pins = "gpio95";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk7_default: cam-mclk7-default-state {
+				pins = "gpio96";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci0_0_default: cci0-0-default-state {
 				sda-pins {
 					pins = "gpio113";

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
