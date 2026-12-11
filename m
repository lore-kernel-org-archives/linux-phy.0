Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96773606A31A
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 10:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZS5mWpDd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XQyl0VKc5h5ajLV6E8Nxr7J8XV78yvKJPQnrRS2egMU=; b=ZS5mWpDdMCxTDoS38NacWo1iYc
	dPXHcDggvQ7OQOrcRciwUYAmc5k1Q54ZyGOKRMujFeT/VSknVR4PdkQbCvnaUoeuYrrsLIvkZZYlf
	krWkzL+5aAg57tg/td5rnBC8Wc/WoXukX/4dfMpOhiFeWxyit3kt2mpV9H/W+mvnwyrbzjqCdxWcb
	mJluEnvokT0qJZgHMKRWEchVUZiyQ/aUNeGsIjZvN3VIYLWfF0UjXA6QABrz87tv5hORnhBD6VU7Z
	op3PefSVXjhilsQFqceQ8BBK/mHW2ujEeRsHZJ4Kjnj04uI+/6LwLxchn1clfS+NsvaTpSIWW4A07
	XkqJmZ7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyLy-00000000Vhm-1RWK;
	Fri, 11 Dec 2026 10:59:54 +0000
Received: from smtpbgau2.qq.com ([54.206.34.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyLv-00000000Vcg-14It
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 10:59:52 +0000
X-QQ-mid: zesmtpip2t1796986767tee8b8878
X-QQ-Originating-IP: NclBrX++wRq3W68n5EY7BptH8Q8XIMf+t4q4ztatyaQ=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 18:59:21 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 17231756861679645234
EX-QQ-RecipientCnt: 15
From: Xilin Wu <sophon@radxa.com>
Subject: [PATCH 0/3] Add USB3/DP combo PHY support for Milos
Date: Fri, 11 Dec 2026 18:59:16 +0800
Message-Id: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTMJ04ChXsWwsHUKQ4SSjhoM4
 e5UWb7F/xsoJ2GFa7FB4o+oxDmDygL8cJ97Rnlkg6nMhQwRTvKMij5OLuIyfLG2lQtNsJZaB7l
 aEgdZ/8dbd1rfbmT/+m1g3w/y2FhdcwAAAA==
X-Change-ID: 20261211-milos-combo-phy-490bf5f9918b
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1393; i=sophon@radxa.com;
 h=from:subject:message-id; bh=O35vxfkRMbG0hgEyGguQ3LQnv+F/dwj9bx1LFyOVXJs=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNnS1zvb21uupK/cKyGwumn3Ls09uo5sTxbNE3onJ8PtZ
 jHp1lmFjlIWBjEuBlkxRRaFeIa57JW5156KlerBzGFlAhnCwMUpABP5NIHhn/mDWsHwZOUpB+pu
 KLBcjRHtlU0/tvnzlGjVIAH5ad/2NjL8D4ncdn7h1la+KyEiq75cOXY0s+KfZmjgvLLTd+tsFh3
 bwg4A
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Nf6zhP74XG+b8lOg4VImnZNcHbAasWLd+poxPOqxIhwskCTXbOQGMpWv
	ubD5s3KqM6NXrtkRDBPWJVKgpWKHSCbkUjKD7gZg4sJImxCWzfRjC+6QQSqB3tA/qQ3kw2U
	kmFkhwIF+q9yvQa842FfB9wz8fSZpLaG61U3KHVnxn1tXBx5lrehrLQrQ/UA1xDAvuCvlOC
	TfpcoUvjnb1HzlidlqOGft1T6UiOLE4OGVS8fO/EZtTYFnq9dceAdjhvT+yMVICYDLuNjx/
	eD3mluxtg9uErV6okyciBf9oT/8km1LL8PA4+GOclCvf2lPcEqOTSnB5VAxZUWtgWkWZ9sQ
	c8N1MGOJJyz+6nR2tQN8BBpMh8GzDOAvSRfRH1DNEitKDehAxKx+bk+0ObCtgr42gsn9pRF
	xTWh3PS+sWBH5M2p7h0iV4OKkgLnxGhPJkgtVEJMD/A/w4NY8PlHGkJNgtKSlmmW9M9IXVa
	tQ9SIYdQpPDcMJZEgGcomG+95ZdWmy/py3OHAruhWZr3CAzKsG3aXqzXYYseEvEolGHt25Y
	HJCVRpE40TUsoXHiZdpiqFJkAe476n8bP/g9SpG9eK/lbeByN2q5xq1XRB2oq5vztyVlQ5o
	UJ+9hzQXv+BzQXNFqRBkB2xg1GJwIWiJTrTuFUuEtVRSkC0k4inRMqm4cTuLzAnK0vEZXcL
	Unxq7VC52QmUYtOZQsqPgQ8WVZT3KyZ4cDib9HNZECC0gZl0KTd5npcXc640xIsk6TTd6cd
	LG7Mq6iAY3giYtzSDHnypkRxHAW8bTHyfblCEbM2EzTy+9tydFrTAHYUpOgRgIsJ5cLbqMc
	JjJDDTzRg2Ni5MA12/gJBvjwdihsL3y7mVb/GUMHuTjgl8lAwm5ATx+dlESNwGu3bXhq1fa
	o/LbIqnDl5KVgvKXjqJmSgPZqxowsnJIgcqb5ygqNV0pEItniuiOD0OxFEaa+V2r13Q9xub
	xeg/DHuFPwLjuFttnnZQAIplV3TrZYCkflmsTByRSZ97+f5t+eEZKp/i1HEcK+0liaw6sh/
	K78O3dcRcbJsk3RxTAENAwxFkEt5uzoQvK329eDCuHSeIXGpVG
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_025951_693715_FF129CFE 
X-CRM114-Status: UNSURE (   6.26  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Qualcomm Milos has a QMP USB3/DP combo PHY at 0x088e8000. So far the
SoC devicetree only describes the USB2 PHY, leaving the USB controller
limited to high speed.

Add the compatible to the bindings, a driver configuration made of
existing V6 tables, and the devicetree node. The PHY is wired to the
GCC USB3 PIPE clock input and to the USB controller graph, and is left
disabled for boards to enable together with their supplies and port
routing.

The Fairphone 6 and Nothing Phone (3a) do not support USB 3, so keep
them on the USB2 PHY only.

Tested on the Radxa Dragon Q5E (QCS6690) with a USB 3 Ethernet adapter
on its USB-A port.

---
Xilin Wu (3):
      dt-bindings: phy: qcom,sc8280xp-qmp-usb43dp: Add Milos
      phy: qcom: qmp-combo: Add Milos support
      arm64: dts: qcom: milos: Add the USB3/DP combo PHY

 .../phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml         |  2 +
 arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts   |  2 +
 .../boot/dts/qcom/milos-nothing-asteroids.dts      |  2 +
 arch/arm64/boot/dts/qcom/milos.dtsi                | 68 +++++++++++++++++++++-
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c          | 49 ++++++++++++++++
 5 files changed, 120 insertions(+), 3 deletions(-)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-milos-combo-phy-490bf5f9918b

Best regards,
--  
Xilin Wu <sophon@radxa.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
