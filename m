Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EED4606A339
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 07:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EwWZxSUt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fk8Je+vh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bfh0A/e2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pKKqmQTwDJV/bAdnibBW2Lfxx5gFnKuSVrBb8LyijLo=; b=EwWZxSUtAAaeTG8IiEyg3ydSOV
	+I2GvgMJ+dA/YxemWWpR9zBFB3kQV9MaoYj4i8gLr4R8rlTw/WRt/Eq1HpLQp/uV7aUgdHtjpJ5oU
	NSTglZS/5tgSnjcYF/rbqecSODbBHcBiM3tiEIvfvTp/V8slq+Wd7AGYG3Xm/cHmNq9VmWbbW5M6B
	PcBDqxQwJGlXZn3C8xJ90xvwdHYPr6wwxRxzUp20KDzQJQPxuWw0LXAG+CcqDKuU2f0ixE75TAquk
	Rprd/DYuGYrt3+DmxyqHGyyWwlR1Is1sU8sGdlpmB5Y2moyG/Ei6LqcaL2du5jV7bDrV2F3rrVXOD
	kYqV/y9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSeK-00000001UnV-3Onq;
	Fri, 18 Dec 2026 07:45:08 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSdy-00000001Ujn-1rTW
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 07:45:02 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PwMP1844581
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 07:44:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CwRQlaLMetSK79ZOvGp74LuRX7Xl5YbK7YtuZjpz4jc=; b=Fk8Je+vhJmCEgh2a
	+qZyW1uXgRIwQM0LfPXFyA28ioUmORmfGHaXeCMuGetAyyTPW9BpMFXu1t3eViky
	dXevtPm8wzycDnQjOb2rOuVFfhISORzOchrgeZ1hmgjerk5A8T/Z79B/mOi4cVOm
	ea/uXaP1xjVozFCjNXjEAUZSMTXjiR/5IClX/olQzXXFMkSOnSSQhNFMiKvALVxt
	foEr+kO0Kf69S3T4gkCi80A0CHur9oUAtJGnOEvCaLW5x4ObQd2BfQtKqnjXeYn3
	yDJLUPw1MrV6/5bbZVgRtA8LLpRQ9k5juBgG5FPn9V6A6lMmW+FwQzmOcPM0fzz+
	yZsuYg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0abb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 07:44:45 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03a137f6aso16904345ad.3
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 23:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579884; x=1798184684; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CwRQlaLMetSK79ZOvGp74LuRX7Xl5YbK7YtuZjpz4jc=;
        b=bfh0A/e22B67F2+xFIiac4MRTKkmJRekrey7zo9WmEdw8yDXqNNZsEABu4AZt/qVvI
         wD9hzyPaqIksr4HNQB99fzzGAsUTmHgW6Kr0ntUuqp3FnJvQIAOWDt1zyeqbzfgyE/3E
         CZfADzId8lsSuy7EIi/2GSESKlWOkSfd5PfBZ8eBvSYz1rFuAH23LagWMI9tusIwTJsC
         4OblvJQWQNF6O/L6jpOG0z6emPVcXAOJrCm8MpVqxMLTi9sekmlTb9kCpI4EU7i5WuhY
         aIN5aaF6BOhJtURdfX/xLNvfxjpiGX1EdglvoLb0ebiJYmpYzNFv3Op9lmP0vq2fMFFP
         excw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579884; x=1798184684;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CwRQlaLMetSK79ZOvGp74LuRX7Xl5YbK7YtuZjpz4jc=;
        b=2JbXMmlwPg8mTec9ItFQByX9ipvVM+hnDmYonqe2YPFaT3r6Z1QHoJyCJckDaCUywI
         ArZgvdHicx/VOI0cvZLKkkkxVOXUws06lJnGOlsrlm5Gpu8dbbXaoAIzG8nO0pJkBLPe
         0XBuZcUyWNyLDheTLPcwKqgR4SrXVprl8t1lx8TETxi+4FYbs7fNxTsEPJTLKWwKRmgF
         ijdtJwpCTGbnGG0bzL9Z58QHuFDZOrGQidI8/lsg6ss8tEpQ8D6ZtFQyb4oAB2dEmXah
         gfDQq9g9OcRGF52mEwnNGOwxwGi7lWsW615gDkDJQguNLiPQfM9BA4FVwP3ZbAcJIUp3
         FSkA==
X-Forwarded-Encrypted: i=1; AL+hErFa5KN+Z8Gu1iPFngdZGo3ljhIlt/lHOvakhqJxfa077Eb9K6W5WRuMOmTbzHgWXU1SO6nLld47LPk=@lists.infradead.org
X-Gm-Message-State: AB4q+uFF2ARQt+jisqEotayCcaYHGyOvazdhexwpT9eQ+Hac4iYp3Y9M
	+JoYxDkWJaLYbqGXQdsiFffs93ZSkU/+S0ZkB9lFoqJZJ8cNXfi6DlS36TCKPgc3sEt5RID5q/z
	dU0rr1frJ0IfHsZbSsBWyDTWtSfRfprQ+SMhAvKTMOBjAF/BLCQo+7c7tDGuuVc9yUc2Z
X-Gm-Gg: AZFdTZekRd7+6DBMjVCn2/RChUAfKsZYCHc6dceT0rTnACXjtXn3crED97GgQeq6MgW
	U+8CRwtaxfh1VuOIXcwDWD6vzEVW3qTXc7K0Ud85grCSpYYEHLl4CLKTKxbhA5XLJr9/FzLKaiD
	CiWGou0jtxGuv4+D74Z6GVm4VLisYmelfgETasVyApvQ3oOky+j0s/pBtrk7t7dG95DzX4WeN2/
	I1Ce4oXX3zW9DErbOa9X/e/Xds2PisxMc7xUX/9jIGqSpIMFkqLY0IpYiJ/E42jZeNGlkuGU1jl
	yxFQjpMRzhPyLu8bVZuFMOvzxivb0BnA9byTgUeDEFUmtYjG8s2JZzXwOHpjX9uSa+hb3GmPjuu
	8pwhQ7s9CH7Zv97Am9Jt4Kn2yhaYbZNiLVFtRlO5qF3tYiqpBuU0JijpuCmXhhV/q3WIu8HX4LK
	t6psYqJI5LphppSGJB
X-Received: by 2002:a17:902:e551:b0:2f0:4e5d:ff9a with SMTP id d9443c01a7336-2f5492c0588mr38161905ad.55.1797579884366;
        Thu, 17 Dec 2026 23:44:44 -0800 (PST)
X-Received: by 2002:a17:902:e551:b0:2f0:4e5d:ff9a with SMTP id d9443c01a7336-2f5492c0588mr38161305ad.55.1797579883642;
        Thu, 17 Dec 2026 23:44:43 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54d44129esm33757075ad.59.2026.12.17.23.44.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:44:43 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:43:53 +0800
Subject: [PATCH 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-qcom-sgmii-scmi-sa8797p-v1-3-c16e2ca405b7@oss.qualcomm.com>
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
In-Reply-To: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579865; l=5356;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=z26haLN2lza2KgdBv5X80RJIV+R6FV34DBCvTAQdqb4=;
 b=WtJJEk43wUOJ82RoP6CtOdBDlqkx0d2kIB2PYeXiDX9ZicArOsP/x1YRJwmXTyhOLi/DDOZl0
 J/kle+40XBnCGUj8nsQyPWRzg3nG+fLXXawgAgujhABdrMUzYaVCVGP
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-GUID: 3MAaGjbYqZvNChgHnN2xtL9vKa_NKJ18
X-Proofpoint-ORIG-GUID: 3MAaGjbYqZvNChgHnN2xtL9vKa_NKJ18
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX1dnAWMRptGhU
 G/c4xI0bzduUdb8hYt4rDTZgxivpN2u0vEfql307JM2YqfZxYuQEWMcT9gpJ5sWmmt+EGywQe02
 83SGet7/E6H5V/Kb4zEQOVzUOeWZTrmuYMcckeF0Cl0WAmkjnSBp++YOf8oHg1ivfMm0GBfcuVA
 X7wvzLURrY2FC5gtmQgDVoWlBc2Ny6Qyyt7k0gYFU1LoGvE23+//u1F72nSNughxLqonWAUwQ/L
 6xxcgeojUR5JdS/voq27TnjpxH2j74R/EXDfYMg2srlHecVZPUaafr0uduBzNEFplw4DZF2QJt4
 GTtHIR2wRmvoLf858p4IglJhg2oy+Q+bc76st444r6y5c9xVfNcLEFgVdNDe4cIPcN1qO5fYmOe
 UopeOAgb6VAz9tQPLO3GlsYuP3iO9Hc2NHXlpn6jtmohiXNiR8PJqLBxyTlK+qW78pKkQ+oiv+2
 27ueZh+qYUBBvM3Wlrw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX1PZFt87As9fc
 pdlxuoSylGrLyAIVvCXMHi0VlET3X45EfE4MOXN29YN7MUffrozS9KBlCq0+2NAvdUT7NwjsqnJ
 WSsjD7MC8QZNPmJ6QOS6u+5OmBvHSso=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24e46d cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=q3DNzBO8ZRoM_QPTYHkA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_234452_115658_EF218358 
X-CRM114-Status: GOOD (  24.37  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SA8797P supports only 5GBASE-R, USXGMII and 10GBASE-R. It has two
SerDes performance domains: "serdes-5g" for 5GBASE-R and "serdes" for
USXGMII and 10GBASE-R. Add an SA8797P config with the two domain names
and its mode table.

set_mode() takes the domain from the mode table. Switching domains
while powered on is not supported and returns -EBUSY: on SA8797P the
SerDes connects to a fixed-link switch port or to a PHY with a single
host interface, so the mode does not cross domains at runtime.

USXGMII carries 10M to 10G over the same interface. The lane rate does
not change with the link speed, but the firmware scales its
interconnect bandwidth vote with the level, so the level has to follow
the link speed. set_mode() sets USXGMII to the highest level, 10000,
and the new set_speed() op then sets the level from the link speed in
Mbps. For other modes, set_speed() does nothing.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c | 72 +++++++++++++++++++++++++-
 1 file changed, 71 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
index 8d9218d9568d..e4e16f740c76 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
@@ -20,6 +20,7 @@
 
 /* Index into pds->pd_devs[], in power-domain-names order */
 #define PD_IDX_SERDES		0
+#define PD_IDX_5G_SERDES	1
 
 struct qcom_dwmac_sgmii_phy_scmi_mode {
 	phy_interface_t submode;
@@ -39,6 +40,7 @@ struct qcom_dwmac_sgmii_phy_scmi {
 	struct dev_pm_domain_list *pds;
 	unsigned int active_pd_idx;
 	unsigned int perf_state;
+	int submode;
 };
 
 static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8255p_modes[] = {
@@ -53,6 +55,25 @@ static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8255p_cfg = {
 	.num_modes	= ARRAY_SIZE(sa8255p_modes),
 };
 
+static const char * const sa8797p_pd_names[] = {
+	"serdes",
+	"serdes-5g",
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8797p_modes[] = {
+	{ PHY_INTERFACE_MODE_5GBASER,	PD_IDX_5G_SERDES, SPEED_5000 },
+	/* Initial level, then set by set_speed() */
+	{ PHY_INTERFACE_MODE_USXGMII,	PD_IDX_SERDES,	  SPEED_10000 },
+	{ PHY_INTERFACE_MODE_10GBASER,	PD_IDX_SERDES,	  SPEED_10000 },
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8797p_cfg = {
+	.pd_names	= sa8797p_pd_names,
+	.num_pds	= ARRAY_SIZE(sa8797p_pd_names),
+	.modes		= sa8797p_modes,
+	.num_modes	= ARRAY_SIZE(sa8797p_modes),
+};
+
 static int qcom_dwmac_sgmii_phy_scmi_power_on(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
@@ -152,6 +173,8 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
 	const struct qcom_dwmac_sgmii_phy_scmi_mode *m;
+	struct device *dev = phy->dev.parent;
+	int ret;
 
 	if (mode != PHY_MODE_ETHERNET)
 		return -EINVAL;
@@ -160,15 +183,61 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 	if (!m)
 		return -EINVAL;
 
+	/*
+	 * The SerDes is connected to a fixed-link switch port or to a PHY
+	 * using a single host interface, so the mode never has to move to
+	 * the other domain while powered on. Changing the mode within the
+	 * same domain is still allowed.
+	 */
+	if (m->pd_idx != priv->active_pd_idx && phy->power_count) {
+		dev_err(dev, "cannot change performance domain while powered on\n");
+		return -EBUSY;
+	}
+
 	priv->active_pd_idx = m->pd_idx;
 
-	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
+	ret = qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
+	if (ret)
+		return ret;
+
+	priv->submode = submode;
+
+	return 0;
+}
+
+static int qcom_dwmac_sgmii_phy_scmi_set_speed(struct phy *phy, int speed)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+
+	/*
+	 * The USXGMII lane rate is the same for every link speed, but the
+	 * firmware scales its bandwidth vote with the level, so the level
+	 * follows the link speed. Other submodes keep the fixed level set
+	 * by set_mode().
+	 */
+	if (priv->submode != PHY_INTERFACE_MODE_USXGMII)
+		return 0;
+
+	switch (speed) {
+	case SPEED_10:
+	case SPEED_100:
+	case SPEED_1000:
+	case SPEED_2500:
+	case SPEED_5000:
+	case SPEED_10000:
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, speed);
 }
 
 static const struct phy_ops qcom_dwmac_sgmii_phy_scmi_ops = {
 	.power_on	= qcom_dwmac_sgmii_phy_scmi_power_on,
 	.power_off	= qcom_dwmac_sgmii_phy_scmi_power_off,
 	.set_mode	= qcom_dwmac_sgmii_phy_scmi_set_mode,
+	.set_speed	= qcom_dwmac_sgmii_phy_scmi_set_speed,
 	.validate	= qcom_dwmac_sgmii_phy_scmi_validate,
 	.owner		= THIS_MODULE,
 };
@@ -248,6 +317,7 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_scmi_of_match[] = {
 	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy", .data = &sa8255p_cfg },
+	{ .compatible = "qcom,sa8797p-dwmac-sgmii-phy", .data = &sa8797p_cfg },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_scmi_of_match);

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
