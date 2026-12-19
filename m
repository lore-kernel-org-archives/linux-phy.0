Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F0C606A32D
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 01:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=amaGcoSM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gwSK+Gfe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FKjGljdR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NG3DQvxdnBp6i7/GQ7eCYsvx5OK68pjFSTeYe7b2rSA=; b=amaGcoSMge+TSWeKUTTHNQLXeP
	ZCeMVHf/lm0zp4qdrfTVmLKJ1lOdvLhNSUEP1bPoWDLKDygRdr8STf4vQMc82T3uO1e99DAbBHWM/
	a12/B+G9MF+/Al4LKrADnF+RfoCWPALc/BXISCraErpDvboOHgg7ryCwLkFz2CyxfSDIrhm7Vc8Lm
	FW2mDOc+e2Wdlc0XA3Z3ExPZDmPdtPNvgBNBXgIxdssPO+m/sST8wyBMvGoMJzj4z1CevgYWXgF9Y
	3XlZzTHlRQvYw7EP2JwLM/GQ/GqqmPZb5UJWM/zt3ne0qxR7fZ71nJZUEL1mzJBhFjyy0r1PlTFkj
	78ycB05g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejMz-00000003tsp-3kZD;
	Sat, 19 Dec 2026 01:36:21 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejMq-00000003tr5-2StC
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 01:36:20 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQqMD2672023
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:36:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=; b=gwSK+GfeW1JGU82I
	tYYZZd9fuSFMJkI3jMaFq0Y0i08Cu4Iuk1VKRC2wqj77noB7DufTkDZtr43iOLPD
	LnjHFns6TAf5F1hCJYxfvHNUpBi274YbyWqgKNh98qfuPs3M37qPvKnwNnmNU0NX
	26jn0YmoeDomHPz4658wyC5jOxDdOWqAqwRfQJBo8a6s0vPPfHi9zjgwZhoGYXwu
	qxxpd5R3uhk6zto0pmtx46759p4GXLAZa5Z6pHkaP/PVduuXPYGQJlKOiVMEK+E0
	Qa3SgTwd6yIb7HdG9CWHCqFFCvm2QvTAR+dosRUhsGLa64KJ/Y6T1Y+PvExrTy3E
	MhzkDA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1tbv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:36:11 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so1897059a12.3
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 17:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644170; x=1798248970; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=;
        b=FKjGljdR0vsjTthi64iHQtzOYPjDRK0VAcyw1S+gfOXoRe6RfkyTwxZOi8O5/Jby31
         +Apg2sk8M7nvSN2tJTBPlODD8rHA28A6S5q7WVfiTahU0/bt/PJdyWUE+Gbudr/wR7O6
         APnDdk8OIcIGqzFhN5ZbouMRZoT6fnqaLgkCcYPCQ4db3XjVgeUNtnqSOI/S4/rr/kkT
         bRfqa3icyDFgdd/ikgZBsPOfjxFhjUpFSb3bfK2rQaoONksOxt89l1QcbZtoV84Te/DN
         Z+ToAmVPXTO/gVshK4STsyDgy0yDini5xHLDuzT+LPmcosPMORm2noMCDicIJh8OnOy/
         aVaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644170; x=1798248970;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=;
        b=NklJ/4nWvXdOblhstuWX0DgE8lCyHV1rKRRa+X9IhZlRut6jgduaOzLVTHKSajyQuI
         6mZQdNjJ1cZ03HpfChhiCzqqMri4G6nRzoMoAMMSFWyFNHWc5Ijb+OcJton+2o3CMRPB
         zZ2ytqzs8+4bPvgKVYSL7ES3BMs7j2NJke/ZahApUWgpQqEh+0+uCiqVWZXn2OaciD36
         YIiv+GlajZmzruVHeWNuvvFmQONa1Erj6aGPEkVe/9JE4icVZmnGLw9jNfucHxchIKjA
         x3dpkZzMCnpJoJtokVns/VdkshOI4sNbqi6Lb4G1ocG9wRmrhBeOK6B8UwblJ33YjZkF
         vbrQ==
X-Forwarded-Encrypted: i=1; AL+hErFFPpDmwf7/+QCYW2Jd/j0rqWSlLccONRcKuIG4wvzogV+tliy7MXc7MVoIePC9019FliDqHCZ/FkQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uEOFvKLOnPXrw/HZu2TvLfzkbRGWD8h13IsbzAUV9Y7bO3A9fML
	webxN6eOwY1ceijEyCM47Bd7Tv5XLx7roGxvgh0TKxd4HV98IcHLyVUfgOoJyfZioN4DrfRmiuu
	OhoRB9P6glnpk7aFd0IN/+XpytRGhDesrTgmAp1+kPDpF2cBBq7MZca9afdW5q9E3luhG
X-Gm-Gg: AZFdTZdxPQSrtt95RBouoV2tbIBEul14Ps3HzkGbuBT8eMOTvVbyoD/Diaj2rOD0pri
	x1ifnzXVaAmhoiaNWCioan8wKuz5/JI9iWGoOKbAmJtEwxZAB5iIIti+5WCIMpLj0XGK6LQq9NC
	CIk3ZGYhBY8/Y5DuzC/hYV0KtaI9xk+c5qZkiVDAGgb8cAHW0ojuUaKUn8YBJpCRCtsH8Cq4iP9
	cMVY37/Tn7wtLspuxXzkvLNmvKmrzFHtkR/kh/TdeTDBHr8Gj1ArQB5JZZ6Xp89SBKfqcf3AwTb
	W+60UhxXU6BV6/WarwXh6FBj2RotPf28pSJ9Bk7+kM34Rvtut2eDfqlrNEVpy2RWmycu3WgBesp
	OXbF0wZtjtS8vvrdCpnN+R1ZuoeJ5GAVoDVhMVhXHNZgl6PPyJAA3EKOsb+uRlm5yBhNSs8AccU
	CbFVJKeb7xJdAIqbWnK2A=
X-Received: by 2002:a05:6a21:e086:b0:41e:ccb4:2c70 with SMTP id adf61e73a8af0-42cb6e9ee07mr395133637.63.1797644170445;
        Fri, 18 Dec 2026 17:36:10 -0800 (PST)
X-Received: by 2002:a05:6a21:e086:b0:41e:ccb4:2c70 with SMTP id adf61e73a8af0-42cb6e9ee07mr395119637.63.1797644170006;
        Fri, 18 Dec 2026 17:36:10 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.36.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:36:09 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:48 +0530
Subject: [PATCH v2 12/13] bus: mhi: host: pci_generic: Add support for
 Qualcomm Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-nord_ep-v2-12-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1763;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=eC9/2oEBPtJ9EcM9vEQlFBFtczSle3VZsxtEMKxaKz0=;
 b=8n2KBVtsSMV9oYdzuQc9Aa2RdSlGC+eDV0vBUsTC9NGeebmvb+Ga5yTDeiE5HS0tD6oA2xHs4
 d17dbJyo8emCQBWDJVqxmRdQNpgGIsDhULBDTQZxATDEMxfS/laEqbI
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25df8b cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=8AirrxEcAAAA:8 a=Lb0v6K7ttqxKYt_8ejUA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-GUID: VrBPQB4JOwY8iLjJcKGZsWTRpDJM7_rh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfXyLrxkrFG8kJ8
 m4eP7L2bUqTRZb/NdAq31/6LkfPjLadgfwM2inMYZWzcq9miV6NEXMI7qiFIQ8WlgcJNNZmtIUf
 mc3NsPj3YjYhvMfPPmWJ6SFklQiC08TTTSt04D34hmJPWkNjAtdn5nBApwX18SODW6zIgYsrNVh
 PkL1vxAdYWOwqDqhMSH6a0I6MAp5E5MBmmvIecUDmKmCooKeHyYGH88kMdOBmMR6hZ6FKzYa1yC
 sA1C3nfNuaid5nSngrIxe0gGGzbOJlDsoSZ5FxdxT3Xw1oitrxjAXY9q+McX0S+QDmD1sZFeAS7
 G//qhXJS4Cq5Myzr0Hxb1coFhWgv8++Hx6Ks+fdY2FAuV5NG620Hh+Tg26jrlWK865V2kGSd0Zg
 Kt09nQhcQOH0SdL/HxpEJ8ueiSVfX1hPl9nFXnqJAgEzUvqbQgpuqaSdeTF/3N5kaRdBMz++fMh
 Nu6q+r1/ty8OQNTefhA==
X-Proofpoint-ORIG-GUID: VrBPQB4JOwY8iLjJcKGZsWTRpDJM7_rh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX0aZZGcMhPdm4
 xbEyBZya8tOZoL5clPvtOBjATax0CMr4NZ2AWclnn2d/wOtsoslQrLLyjPoggvMrSQKZQsEihas
 a5x2AO9kaXejyYQ6f53E+7z/wpi+/CU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_173619_404797_67ED0844 
X-CRM114-Status: GOOD (  13.08  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an MHI PCI device entry for the Qualcomm Nord endpoint (device ID
0x0142), so a Linux host can enumerate and drive it over MHI. Nord
exposes the same software IP channel configuration as sa8775p, so reuse
its controller config.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/bus/mhi/host/pci_generic.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index ca9ef4aaa014..e911f4b5a98e 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -383,6 +383,17 @@ static const struct mhi_pci_dev_info mhi_qcom_sa8775p_info = {
 	.sideband_wake = false,
 };
 
+static const struct mhi_pci_dev_info mhi_qcom_nord_info = {
+	.name = "qcom-nord",
+	.edl_trigger = false,
+	.config = &mhi_qcom_sa8775p_config,
+	/* The endpoint places the MHI registers in BAR 1 */
+	.bar_num = 1,
+	.dma_data_width = 32,
+	.mru_default = 32768,
+	.sideband_wake = false,
+};
+
 static const struct mhi_pci_dev_info mhi_qcom_sdx75_info = {
 	.name = "qcom-sdx75m",
 	.fw = "qcom/sdx75m/xbl.elf",
@@ -977,6 +988,8 @@ static const struct pci_device_id mhi_pci_id_table[] = {
 		.driver_data = (kernel_ulong_t) &mhi_telit_fe912c04_info },
 	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x011a),
 		.driver_data = (kernel_ulong_t) &mhi_qcom_sdx35_info },
+	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0142),
+		.driver_data = (kernel_ulong_t) &mhi_qcom_nord_info },
 	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0304),
 		.driver_data = (kernel_ulong_t) &mhi_qcom_sdx24_info },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0306, PCI_VENDOR_ID_QCOM, 0x010c),

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
