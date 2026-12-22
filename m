Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4127606A333
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 05:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lQGl1Q39
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=F6c+6jtB1MoGpZlzHA3UaXihjJMTb/FBEwmtO8Ft/zc=; b=lQGl1Q39EajXCb1FXdwQQHOY8E
	kqbxfcSc0caRQHpnd/gBo1aoh2vZteLhyRLVVji7ie/qE56Pbmmu6zVrULaZosCeROSjxVl3bsaTa
	t1+LE7tOf0B1zNEGIVKCBQ9SdtWYxq5FMO4nb1iJel5yb8PNc/8CrkUWnZ/XJ9EF1QPCdd95ySbXi
	VRgMBpw/hfSQa183PTITn4jT2NHIz9kIH+8NhZCtPQ88m5pDM9dJcs2kKRmQAUQivC7UWXShy5TG7
	ZEL5VJy1TNnq3Z/uEzc6gd2tYKYRDvo5WYpGAjy1/05yy9+97ru0KD/OXQUn8uocKsym46fAbSe1v
	upn5+W/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsdm-00000009mvi-15MR;
	Tue, 22 Dec 2026 05:42:26 +0000
Received: from smtpbgsg1.qq.com ([54.254.200.92])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsdg-00000009mt2-3CMP
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 05:42:24 +0000
X-QQ-mid: zesmtpip3t1797918121t70a99781
X-QQ-Originating-IP: /TEiodXrmOiXPTx+e5Mwpr1tIf44QwawxxzSumaK5Xg=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 22 Dec 2026 13:41:53 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 6863271244871601384
EX-QQ-RecipientCnt: 17
From: Xilin Wu <sophon@radxa.com>
Subject: [PATCH v2 0/3] Add USB3/DP combo PHY support for Milos
Date: Tue, 22 Dec 2026 13:41:46 +0800
Message-Id: <20261222-milos-combo-phy-v2-0-b9c41cd57e46@radxa.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBBFr0Jm7ZhOVbSsvIdh0UIrY4SSFgmEc
 HcLrl2+5P33F4g2sI1QZAsEO3Jk3yWQhwyqRndPi1wnBilkTpIIW377iJVvjce+mfGshHEXpxT
 dDKRVH6zjaS8+yh/Hj3nZatgym9FwHHyY98uRNu9/fSQUqE/5NdfCGRLqHnQ96WMyoFzX9Qsxd
 UUxwAAAAA==
X-Change-ID: 20261211-milos-combo-phy-490bf5f9918b
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 dragon@radxa.com, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Xilin Wu <sophon@radxa.com>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2122; i=sophon@radxa.com;
 h=from:subject:message-id; bh=c3iZFAKzfU5K94kK2fBQqMnYCHjv0vUmssZl5c/ji4U=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlavIvi9z/6/L767fJf25dX1K9MFdJ3rtnryyOeeUli7
 tpzGvOSOkpZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAEzkpz4jw8SqkvoZr29XTGHM
 mN/yaJJQ7RP1pcJuC9TcJsvsaj0k5cnw3y/wmKKTXfP5P6EVC+xcmGffEsysPWyr9uaIgOXbrqa
 PbAA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MCg5+ArSTX6cLLV1fwUsUsHtiVs3GP0UWrq6hoyGoR8rQn48md/5yVJL
	pAc8+evZm3VCKbL9GYIJwXahYqcli23GW0ht4zu/+YfQVHPMQDpKKhrz6/QDL6bpbxbrrZE
	SHReYUVTsWErlHrkDe1j2zM2/wq+PLuflkkE+0RFv5tpU0X0vnxAlMZp+q79oMmT59c9xju
	eP/PRNsl769wR07dNeW2wM7F90kvBx4S5PO/ZngGp3iXfb1BistNt49thqwqlA8NX22wJOG
	MS2Ys3XYB+8Y9h83LaI56q5ZYkAQiXVLYK7KFt6Po/I41Ju03LH2jnotW2YtnYEArO0M2rj
	ASe7A83Yr1j3YPSJuWlYxjvz6+tvpKR7aIN2H18yteJHes4R8gCRh2g3aBFVEuDUpfTNOuq
	K73kAcbQMjE4YDreJTS66t6BKeKcgDfT4jkBeT0Ft4awAcPFcV3pXs4MhLRKldb8DbausSx
	PaWIPymc5sO7JUueVs3FZsOqv08fcq3zFkkfa7ZK443efyP89anbsPkRZuUaNlEfO9+fTdd
	06/rZ+oqUbLDz1BoJrqg+wqT9p1MyTYOp2pWb/my9G74g1RrgYxpMk9iXDAh5p7PGPfk27W
	w4Hk/mQikTVtEI2rMkdlobDrylGKNsql77QoxxMtTOsPVn+vq4b5ytMETgb1tRSVgPjywhp
	OP4yL9Nelh6fwJFVEfHpT91Me77+2y8eAupqCNcKcsZ/sYqxhdP9B0VRsQiYTn7jFQVQDKd
	3DdBuLc3REyI/o/UDrT09oYWBXoTbxfWbp7bW8b/uyR8yXrw/gyIbgBbb1ytRJvbM2D/swg
	gLxXuGd/4/mztWS7ywcI0vDvE9e5phhEtK+iZgdFGa5OvXTvZV53oaQSj6EcEldxkMVn+Up
	NGTYyVQJiYFZe89zeZi41TH7+OvZ6QEAkBoRVBQPmdrKwac+d7yI4i3UszyPg7CSoT4U+ie
	LgHr18wD8n5ZV9xiuOYXrxdRiTQqtGRYPmcZyEsvrBO4sfc0yVVZVAtfe1bf6inKjb48Avb
	myCTrLoSTaARpe2GNoBMIylEf47Qk=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_214221_198045_1800ACAA 
X-CRM114-Status: UNSURE (   7.74  )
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Changes in v2:
- Put each clock-names, reset-names and phy-names entry on its own line
  in milos.dtsi (Konrad Dybcio).
- Collect Reviewed-by tags.
- Link to v1: https://patch.msgid.link/20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com

To: Vinod Koul <vkoul@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org

---
Xilin Wu (3):
      dt-bindings: phy: qcom,sc8280xp-qmp-usb43dp: Add Milos
      phy: qcom: qmp-combo: Add Milos support
      arm64: dts: qcom: milos: Add the USB3/DP combo PHY

 .../phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml         |  2 +
 arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts   |  2 +
 .../boot/dts/qcom/milos-nothing-asteroids.dts      |  2 +
 arch/arm64/boot/dts/qcom/milos.dtsi                | 73 +++++++++++++++++++++-
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c          | 49 +++++++++++++++
 5 files changed, 125 insertions(+), 3 deletions(-)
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
