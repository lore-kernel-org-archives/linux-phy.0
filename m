Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E22A606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 30 Dec 2026 08:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eJwdK4YX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KAtzIfVMUvdThkv7V5dz/fz2/S6LZ0DXXLtqeM/Sm48=; b=eJwdK4YXqc5FLgnWa3wtNJa9ay
	BmPcVF3uxcXvj1y0tTIK4cFJeMMvFRuWwE0q7Z/3Pr21TDrEWHZTxNd0+lZbBWuxHmoaNLrSniBC+
	lSXetol7xCpwTWkbrLR6/sd/12B5HNE3mETM5TuKBC4f2LlKSK20wHEoiYFEMDq3elkipoBWjNs4E
	BL+Z7O0rkiQcP4wJl2AIzrbGtD+/EcSWAzTmtW2w5vgP9xAN8GE3vePTNwVAOQzN7NJ1F3MISv0hy
	rTz5WIKYafIyZCAywV3/1Pj7GR5ceP7GBic9EkmUNyiDmBLmqow2/BGwD1zChfXyXGYG/V9rC2+FE
	klIJQPeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiobp-00000005AvF-0Bd4;
	Wed, 30 Dec 2026 08:00:33 +0000
Received: from smtpbguseast1.qq.com ([54.204.34.129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiobm-00000005Aug-1VQq
	for linux-phy@lists.infradead.org;
	Wed, 30 Dec 2026 08:00:32 +0000
X-QQ-mid: zesmtpip3t1798617592t2540ba72
X-QQ-Originating-IP: gIt9oYaNdNsEuvNtU0bu0GO3HSj+P7cCX3HOz1KjfDs=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 30 Dec 2026 15:59:50 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12503848784496605998
EX-QQ-RecipientCnt: 14
From: Xilin Wu <sophon@radxa.com>
Date: Wed, 30 Dec 2026 15:59:43 +0800
Subject: [PATCH 1/2] phy: qcom: qmp-pcie: Add QREF supply for SC8280XP PHYs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-sc8280xp-pcie-qref-v1-1-82fab6b9f286@radxa.com>
References: <20261230-sc8280xp-pcie-qref-v1-0-82fab6b9f286@radxa.com>
In-Reply-To: <20261230-sc8280xp-pcie-qref-v1-0-82fab6b9f286@radxa.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3058; i=sophon@radxa.com;
 h=from:subject:message-id; bh=J2UfRmzUs7GqsyXXQThYpCm+UAZ/QART3wvOqTju2T8=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkmOz/b74mOcQ47v1zti77Q4kUySuKSe7g+LZ7uXl23k
 P9zdc+0jlIWBjEuBlkxRRaFeIa57JW5156KlerBzGFlAhnCwMUpABPZ9J7hf9hTOw/7f5e2/jCt
 8g4XdHfqeSM6e/qVSuaGK338y/wsjRj+R1udus78Z5LYlLhZd1SurvxQ1Zb0M/tD+oRa5WMlG9r
 r+AA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Mn6sU2dhbGGPnRwDj6py54mtoxrvwQ67GYF6Xrb3/smr6e5oMpWAQAH3
	BV+I1VUMj44CxJyOXmNwdGtZt5fAJpvDZrR8cQEuycT+bEHqJoY+NHYY6X+6RpNheDxM/uY
	vpaHF1Jk4d93Ng5vbRWMgAZeDCDpCtz1pfL+KTC/yI0svASaeWKvshstu2muIjcD8TGIDla
	FAywHO1V8uLZ8vHAiQQIp7zlmuOOaSiSXFPIWlcGIx/MK9YI6x5Indg6LAUckZvJSfR2lk+
	Q6xQ4lJsbu39D7MqRD3Pp+dVqu1vPY9tYv/O0DqVaN2MKaya/k40NIVLHaDoEM337r6YUKD
	hD3Ijjqwc77bWAM8dHafYWBjwu2P/cam6jfaMHtFHm6YQ8JBxarg2+c+nUTj3TWYQ1YQ28R
	467kWywfa+8L8qjVXrImqtOHML/3QdZj7ASxhZFTg7PZUbY6/Ui4vXfKNfW+ghlvqcauV4R
	Iu4jIWFMv1BuBZgdkWkQIQE1hMCOkIXaAvIvA0zhz/RgEfA53udmaWT9Y7/qI5J7coZ/r9a
	neE5OjxyXxjcWnsSK+D7dj7LMrG7bbvcw9NPnGqsKNIB712x70rvcx9WEWUcj7pFy5QSRPy
	+Wk+cru7V70hx10yNlaE3mGC8tx6bBsqKSHrAEcNfgGdhJyaQ+KzWZvpsDeq0bAYoNy+K1z
	lgzaiLwuZiPWS6/AH34flf9FZPofnLf7I1TP/1JX+4rsEuq62tlTrV6/RItu83EQe+9GYv0
	T2tN+NSUHEBw8/s/FGMXiVC5jAn49vVdmAUONAxE+3G10avQ+tI4w5aRjtbTQxMIEqJt97x
	l0yrfOzQgvDjq6twi83FORJh99VpFQU+LpMrWgUmvayNUdiSRF7igodjArLyEpi2Y7J3uI+
	Q5yyFHuRF2kZgzNvkaNoUYDFc5zVZp02ImbvYVZ8A/0X1WL+Mgh7KGiW6LEbdntuFh7U019
	CmFcRmitGeOe2bhxOjqh5av8EXTiJFfzi/x5wAyueibuiKf2XQUYW95bjhXKilDQHaFLd2z
	7aW34K6w==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_000030_902180_8D2FBDD2 
X-CRM114-Status: GOOD (  12.54  )
X-Spam-Score: -1.9 (-)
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

On SC8280XP the reference clock of the PCIe PHYs is distributed through
the QREF/refgen blocks, which are powered by a 0.9V supply that is
separate from the vdda-phy and vdda-pll supplies. The Windows firmware
votes for this supply (VREG_L9D on the reference designs) for every
PCIe instance, but Linux currently only describes vdda-phy and
vdda-pll.

On the reference designs the same supply also powers the USB0 PHYs, so
it typically happens to be enabled as long as USB0 is active. When the
USB0 controller is torn down, e.g. by the dwc3-qcom shutdown handler
on reboot or by unbinding the driver, the supply is switched off while
a PCIe link may still be idle in ASPM L1.2. The next attempt to exit
L1.2 then fails, the pending request ends in a completion timeout and
the CPU takes a fatal asynchronous SError:

  SError Interrupt on CPU1, code 0x00000000be000011 -- SError
  ...
  Kernel panic - not syncing: Asynchronous SError Interrupt

It also prevents the link from entering L2 in the shutdown path:

  qcom-pcie 1c00000.pcie: Timeout waiting for L2 entry! LTSSM: 0x14

Use the regulator list with the vdda-qref supply, which is already
allowed by the binding, for the SC8280XP PHYs, so that the supply can
be described in DT and is kept enabled while a PHY is in use.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
index 85c04c506743..d9fbc4d893f1 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
@@ -4877,8 +4877,8 @@ static const struct qmp_phy_cfg sc8280xp_qmp_gen3x1_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= sm8550_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
 	.regs			= pciephy_v5_regs_layout,
 
 	.pwrdn_ctrl		= SW_PWRDN | REFCLK_DRV_DSBL,
@@ -4910,8 +4910,8 @@ static const struct qmp_phy_cfg sc8280xp_qmp_gen3x2_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= sm8550_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
 	.regs			= pciephy_v5_regs_layout,
 
 	.pwrdn_ctrl		= SW_PWRDN | REFCLK_DRV_DSBL,
@@ -4946,8 +4946,8 @@ static const struct qmp_phy_cfg sc8280xp_qmp_gen3x4_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= sm8550_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
 	.regs			= pciephy_v5_regs_layout,
 
 	.pwrdn_ctrl		= SW_PWRDN | REFCLK_DRV_DSBL,

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
