Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137D0606A32F
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 01:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z5XqBSQm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyuMMIBU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hK1YRhjq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5R4rW+N5naSAgiAHHIG4PdTELN7aZhVy12QrF9FqsGY=; b=z5XqBSQmepLtgVrtKZJnMkk8Sj
	sMrFneNym6gAQdxhh6TVxTakJXRPj7agJqSJNQFuxOOEQ3zvnomS9aQiE7Rr85Vq4khJkYsIO0F4v
	rQkVIK7lGOTLEB18kjyPMk+UnPrTZy3L4kn0EbAgrpUwyKLfgQ+Minka2bA1zHOi2bxysfyP/Vh1U
	/x/BfE/a4BNGLqaVjqlT8UYsQuEcZGC2CpSNItdUlyBpUU7NVDfS8JAsu1YcrdLQhiAEw6Y5KneWi
	SIXFDiHuDxaGruDoMDXf1QOQ/CFUYdqiz4EiRBVPAhgmtgVm4lFURhVQiMqhnsJPgFwsDBy7KV+63
	hJAcea7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejML-00000003tlz-3Mtf;
	Sat, 19 Dec 2026 01:35:41 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejMH-00000003tkL-1wBe
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 01:35:39 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRmjH3678471
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:35:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=; b=FyuMMIBUv08AsHoK
	rc0PjiMwQiINb2lzdly6g4dx/o0Y9siOm96qElBVoR1U3mM0W1aVhR2x1l+8XJYv
	/8lInkOReXt2doQMePqRY7Ee418Dmu/N9Zh3RPfL/uTIPwc8uZ8cLAK10x7EX7y6
	w015fGb7InnwGlYhEnIH6dM0zg7w8iNIOqyDtqed+JlTCRDA+P0ihCG/PqANg/sy
	j/A3GPy0rsNPC4EFkiucALGvLEvqinbpRaReLQ1rwJMUYxsYBjvPiUXVy+4v9maH
	4GJeyGzQJlKgKoq9mpB3YBFMqkpN4z+UoItoPpAGL5KwHwwfGT+x8GivA4CLRo4j
	UNKUQQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb3c8yqb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:35:37 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso1539756a12.0
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 17:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644136; x=1798248936; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=;
        b=hK1YRhjqsg2N3DFZYG3Ze9h82G4w3Oy1DFe2rP8mmZ5Z0Pr/v8zS8HSJJTeO+WuJ1u
         LABr1aY5uzNjnfZ2Y7VWev1KLUGh5jEqDN4aB2owaujNlj12WD+GK9aMvICjMkEyeZRx
         45raxcY5HpTlKoM/WnhBkYDi+SM5NNUkQi6HiV2UFtychsJFpvNYlit+XG8NzFOK1t/x
         T8Kh27P5e0xxnYnuWtz6EWkuTDaHV79JrfT7h1/yVg7h0Ap/NROI52R6Lxq9W90yC6lV
         5vqfGhrHDJNw1Pp82jBr+tJ/U2LjVpHEL6HaqdJLG1Rpus7zL/aDeVca2ne0PixVPZV2
         ZvUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644136; x=1798248936;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=;
        b=qNfz+12CztUpUK3T/9h73dBOYV10kewnGfME4SaFzJjUCoSla6XNpopEOf+EDFMJBP
         RCbSBzFl80v3wrfvmw5kOavbPc73FC/gl7SmnozGv9etfulM7JEoweZgS4Z17nXfV8sW
         AdhaUn+K4BE9wm71bnkHG+vXkji5Z330BQwbPFxbktyH4UhBmQtAQJtVqAaCDgHvy7o1
         +3EZC+P+4IuWKMXU02CFE0ByoelWtjeCeXur4oMOWLAYk1iLMMVOlnhLk1VT3a3UDLYX
         tDbcFRd+VISEY/Zt4u1wIVZYBjR/G7oyIyr3Pl/W3njGUY0uQcwE26SDB3CeyQtF/O+U
         BeEA==
X-Forwarded-Encrypted: i=1; AL+hErGPsmS3zbtTiBmfXNJIku0oPzANRDETwWDjqL3KUp57lHdj/0LPwzqMTyTNObMFdwZfyrnIX1/zyYA=@lists.infradead.org
X-Gm-Message-State: AB4q+uE8LuQqfUuER3654AvqDIo4YECg4Hwwm8EMGQA/aqMm/ODnBBlQ
	/2Ym1UTi78SDn/U0A3ak9Y+Jjtz3FvslXDo9aqA6qjXczz3mc2IusRgvu87sIYPcvEu4d9fBCeK
	NsIxkLwSKvejqP9J/8XF4MGQNNhKsif5C2YpcLqw2qtPxOTn8RzUPs64xdpl4cC/etu1e
X-Gm-Gg: AZFdTZdATKG4Dvq0NYAwXumYWlchKTMTy4GccHTt00oyuCC87QN3Sr7UrriDwqkx0sZ
	MbADUZVL0B6TIAdV7LOc4uMakq+4RXzf0wmxJmDnc2AmOEYGL79WdUEAKz7162jd8K1UaNuuxKN
	LhSYJkG4rf1rgFS/RstR7osWiU54UPgrqzq22ZbWLrjAiFtMljyMOY/fjOYFs0c2eQ5AGNCayTn
	J6wJUHM8r2vGGMWM7Idx3h3Fdbfrxae2E7hU15BHLLQpm5qyrhj9HZValPRVLmjiL8AMKSDfcAU
	l2gctPXi3Xt+pKOqJNOnuqf9t+rRIyMhgSwEFCcSdf6Wl3qYdzPk3hw1YKxlLV11Z+iFJDqIyzi
	z4P7XUw/M7LKoXd4kTmBIiWPf4WGKddj4YBJ2ZfB2dXPzbT5wBUky9jtZqmwUEqXbG1+VR2918V
	IVk1lGoSEbIB/rEI9bQx8=
X-Received: by 2002:a05:6a21:3b8e:b0:3f6:11f0:9508 with SMTP id adf61e73a8af0-42ccfd8ad66mr212626637.22.1797644136343;
        Fri, 18 Dec 2026 17:35:36 -0800 (PST)
X-Received: by 2002:a05:6a21:3b8e:b0:3f6:11f0:9508 with SMTP id adf61e73a8af0-42ccfd8ad66mr212593637.22.1797644135843;
        Fri, 18 Dec 2026 17:35:35 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:35 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:43 +0530
Subject: [PATCH v2 07/13] phy: qcom: qmp-pcie: Add PCIe endpoint mode
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-nord_ep-v2-7-1e2287dffd23@oss.qualcomm.com>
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
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=3292;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=52DEYufilcetmGPQg9Wd6e+ZAnJ+pWP+5tEDcbdtlHI=;
 b=c2p1MvRXcBLoC1T8rndBWQmr3qnxUH+aRfBnacrVlbt2YqcGWlRa4/TnEvILJoG3OOl0uc7Ud
 JLMAsC2hTWgByG0At/VazSM7B5z1rcxcBzS8ewKvwif4VyXAwRj8RsM
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: E2V1ozY0c6I7_xB44lsOOwU1YxbdezZM
X-Authority-Analysis: v=2.4 cv=Sa9i5fRu c=1 sm=1 tr=0 ts=6b25df69 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=6UplpfP5sh12OrJsvicA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: E2V1ozY0c6I7_xB44lsOOwU1YxbdezZM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX0YHnvJ2KwTuX
 OVz4yE34izLNiP9tei0lIEAR4rw1qInfYFQs7LuYfKozjo6eKwZ3yZPw+7Krlnp1HGpLdmK2U9x
 3xPcHlNy5LdDI+Y3lpC/kKSUeN8LcYc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX102HwNnbtDzQ
 CZacQquEhwbzKMis8moqUwSIkICMT54kPLh/WHsQWG6mpPQwp7YJsDGwpsL4h9VhUr5lqN5IujJ
 JGiOK7Qo8lv4rC9GpCmuYDxw7WhL9Hl2XT2YghJhqefq5iuXr++GZmk0CdI++noQrGK9XeCC+mI
 GNFmqgRaViiFoBipNYzDHkb/h5f78e0qHeY66KTvefpXyX603Ur6yNnfagTxgFF7PQbICllx1Vp
 5x3uNQ/EgXRmHIuVrPuCzqcbN7DLXp/I92JY5zr2TiRdIXw8s3aXvo5c/h1N3DkA4u6EhqmbtZh
 LxrKvK6+cBiMmSYLuoELc55Eggr7evzXD3287FJJKCg9Kn3wOEwD6xibO+xk0O31hFkD0+TPZKL
 qsvY1kyQEHyGKj0LvU4+8yL6MCpJv7bjawX2yEHU9fSIPZFabQfKpBQsB9vTVV/zqMbFFv3vZgF
 YxaMvHAimzLVuRM3AIA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_173537_993011_83B50AB0 
X-CRM114-Status: GOOD (  16.08  )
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

The register initialization sequence differs slightly between root complex
and endpoint mode. Add a .set_mode() op that records the endpoint-mode
init tables to apply, and an optional per-config tbls_ep delta that is
applied as a second qmp_configure() pass over the pll_common/txrxz/pcs
blocks when the PHY was put into endpoint mode before power-on.

Configs that do not provide tbls_ep are unaffected and continue to program
only the root-complex tables.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c | 26 +++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
index ccdb7748a9e1..72a4f1e5f10e 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
@@ -13,6 +13,7 @@
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/phy/pcie.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
@@ -89,6 +90,7 @@ struct qmp_phy_cfg_tbls {
 struct qmp_phy_cfg {
 	const struct qmp_pcie_offsets *offsets;
 	const struct qmp_phy_cfg_tbls tbls;
+	const struct qmp_phy_cfg_tbls *tbls_ep;
 	const struct qmp_phy_init_tbl * const *pll_tbls;
 	const int *pll_nums;
 	bool port_split;
@@ -121,6 +123,7 @@ struct qmp_pcie {
 	struct reset_control_bulk_data *nocsr_resets;
 	struct regulator_bulk_data *vregs;
 	struct device **pd_devs;
+	const struct qmp_phy_cfg_tbls *tbls_ep;
 };
 
 struct qmp_pcie_multiphy {
@@ -930,6 +933,7 @@ static void qmp_pcie_init_port_registers(struct qmp_pcie *qmp)
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	const struct qmp_pcie_offsets *offs = cfg->offsets;
 	const struct qmp_phy_cfg_tbls *tbls = &cfg->tbls;
+	const struct qmp_phy_cfg_tbls *ep_tbls = qmp->tbls_ep;
 	int i;
 
 	for (i = 0; i < cfg->num_regs; i++) {
@@ -957,6 +961,15 @@ static void qmp_pcie_init_port_registers(struct qmp_pcie *qmp)
 		qmp_configure(qmp->dev, port + offs->pcs_lanez,
 			      tbls->pcs_lanez, tbls->pcs_lanez_num);
 
+		if (ep_tbls) {
+			qmp_configure(qmp->dev, port + offs->pll,
+				      ep_tbls->pll_common, ep_tbls->pll_common_num);
+			qmp_configure(qmp->dev, port + offs->txrxz,
+				      ep_tbls->txrxz, ep_tbls->txrxz_num);
+			qmp_configure(qmp->dev, port + offs->pcs,
+				      ep_tbls->pcs, ep_tbls->pcs_num);
+		}
+
 		if (cfg->port_split)
 			qmp_configure(qmp->dev, port + offs->txrxz,
 				      tbls->port_split_post_cfg, tbls->port_split_post_cfg_num);
@@ -1179,9 +1192,22 @@ static int qmp_pcie_disable(struct phy *phy)
 	return qmp_pcie_exit(phy);
 }
 
+static int qmp_pcie_set_mode(struct phy *phy, enum phy_mode mode, int submode)
+{
+	struct qmp_pcie *qmp = phy_get_drvdata(phy);
+
+	if (mode != PHY_MODE_PCIE)
+		return -EINVAL;
+
+	qmp->tbls_ep = submode == PHY_MODE_PCIE_EP ? qmp->cfg->tbls_ep : NULL;
+
+	return 0;
+}
+
 static const struct phy_ops qmp_pcie_phy_ops = {
 	.power_on	= qmp_pcie_enable,
 	.power_off	= qmp_pcie_disable,
+	.set_mode	= qmp_pcie_set_mode,
 	.owner		= THIS_MODULE,
 };
 

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
