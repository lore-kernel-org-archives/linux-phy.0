Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B2E606A6A7
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 09:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AhMM/Ily;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLHPgg3p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QwdUiSqum/BnE7sGSflqbqvxgUN8A07e/SqdLCbpXFY=; b=AhMM/Ily2GGqe4nfhtRyq8Azfm
	LCxOO/U5SZFp2Y2AJ5ofoEeyb6gvjSHTcwpoSETVLCQ0lN4GIJqsaGVrARjmS7Fjepb5UHHGut86G
	YOONvbr08WR7vQUHa0L7VLDWt2E5ooxCiE4w4vtX2oYpZt8aAF41s766HGOisWJeJ3m68iOiRl898
	2HJ6lIAqR7LkksEq4Gph/kM1t4Ukw+YOIVH1krSJ+IO7hvKqyQ5klL+LB/8aRe2IvtlLJAntyTtyw
	Ig6R+FzozSg5WJi1FDO/DsozljOOIjO2LwJMAyRcv8z1/gqAXTpj7jwmakkVwl/Hsi+aKXnrjwi/j
	KtCI4TIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCgV-000000078BH-0i8F;
	Thu, 31 Dec 2026 09:42:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCgQ-0000000789T-3HLz
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 09:42:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 89755445C5;
	Thu, 31 Dec 2026 09:42:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710174;
	b=0T/r+XLYAUoUnDxZ/qp1FZd/3o/5jedUtMKZ+V2DgBZt8b7CK9IAUKimjWcW1q0uzfNP
	 0p1SVeGG5Lkrg6Wv0v7SSBVqDQpJ8XeYmzAZ6mUc5a28vOlk1HVWAuZGiPHYz7NYEee8Q
	 kJkR+yEZFlirBJCd0vq5vDAy7w21vFWLXp2i0y6bwEsUHoVFXm6Lhzndjb8VHVNiqbodc
	 ySPiUukxTAq6Gt28YnAFsqN5PigiQ5n2RujNdP74TB/ZfkDiRswVIbx7fTnKDV3du2Che
	 tGcOWPlalj+nQUzjeiXMhH7dSM5ubBepNzBUssLaa2akX/IbxTmyb3ZlzDpnPV9x9WQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710174;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Nq5rVgry3PyTjAvFpg/yfFzY8PEF80kZIMrFgS408cE=;
	b=QyfCdOO9NO+Oh5nd9tehl0PPrSdwaG7te27+nDp3bN+Cf76PkKCmFRs3g0SttP/MHtMt
	 QwW1uTupt5VG3FLpzdARyfjnL+ltySn1D/A4l3rXUHBQoEDSuIiSl5/2vvZKjP5tXgqxd
	 NHG7UhNAowF0S6uUHqfa5f0S4+z8xm5/OevWyiFE5XditkpFoQDsyNDEZ3zSUQRK474hl
	 F3egcFh9ahSR4OhWsAKKwTg5rZ69R2cmYd8naquqA5k80iWxYkQ5J7VFFU3XDPTE3WO2G
	 i4N62pEXqkvX3HZewez3mHf22sMAgLuzgjgPgpsiJaL6LfI6ekgIWaHCeuU/eVqx2zA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA4861F008B3;
	Thu, 31 Dec 2026 09:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710174;
	bh=Nq5rVgry3PyTjAvFpg/yfFzY8PEF80kZIMrFgS408cE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QLHPgg3p2YnQ8hN7TkEbmUJ9XQPO6XivI3yYYMIhZ0R9m0LJGxYrQd7cM1KqtXQ1/
	 ZqM0SIoIQ+7ECd0631R1qb5fXCkIylFDInU3ryEaRuEO4OOH0ohTMRf0sSWS6WQmN1
	 +opCGQqzSAKIQcwPuckJBsCAFB4SH41iXUFN+2CI/1Bg5nmWhRe+LCY1fVK8CKn5/X
	 zVdyMA/v3Q5RnGKboaQXVwtGz8I96pd2r+digkuWliIc8I7NNi8bnBnwnEdTzp5rQY
	 99dHiGBXxvhjHn+t0z/74p07FIwDBfoLSWHiUI7ArIxlJG+e/eUWRQhKd/4ucctKE1
	 fOKPoWkpMq+aQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2358E58E38;
	Thu, 31 Dec 2026 09:42:52 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Thu, 31 Dec 2026 13:42:47 +0400
Subject: [PATCH v5 07/13] phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Assert
 reset on clock enable failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-ipq5018-usb3-v5-7-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
In-Reply-To: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Nitheesh Sekar <quic_nsekar@quicinc.com>, 
 Varadarajan Narayanan <quic_varada@quicinc.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-usb@vger.kernel.org, 
 Stanislaw Pal <kuncy7@gmail.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 George Moussalem <george.moussalem@outlook.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=1022;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=JI7l+WS7HbICgSdN9rRki/zsTP6rnovVUHcB7nooYvA=;
 b=CT4T3R9JIYy0+1cowIDigNFZShTPi3BBPbz6tsVf1YTKYWqX6mLXxnspE9CzXGA+fWeuxv3pv
 fVYkSB4yAc4Aw336HhIZcIb9nGOewIOGJvZmw35wwKkyz+guAwjpmTw
X-Developer-Key: i=george.moussalem@outlook.com; a=ed25519;
 pk=/PuRTSI9iYiHwcc6Nrde8qF4ZDhJBlUgpHdhsIjnqIk=
X-Endpoint-Received: by B4 Relay for george.moussalem@outlook.com/20250321
 with auth_id=364
X-Original-From: George Moussalem <george.moussalem@outlook.com>
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: george.moussalem@outlook.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: George Moussalem <george.moussalem@outlook.com>

When the PHY fails the enable clocks, it leaves the PHY out of reset.
Fix this by asserting the reset before returning the error.

Tested-by: Stanislaw Pal <kuncy7@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
index 2531c1856dba..49cfc8fbfa67 100644
--- a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
+++ b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
@@ -164,6 +164,7 @@ static int qcom_uniphy_pcie_power_on(struct phy *x)
 	ret = clk_bulk_prepare_enable(phy->num_clks, phy->clks);
 	if (ret) {
 		dev_err(phy->dev, "clk prepare and enable failed %d\n", ret);
+		reset_control_bulk_assert(phy->num_resets, phy->resets);
 		return ret;
 	}
 

-- 
2.53.0



-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
