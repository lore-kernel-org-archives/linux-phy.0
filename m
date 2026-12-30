Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660A0606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 30 Dec 2026 08:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ccCdbmP1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+nRZAfPHdLNE/HyY/rTcR5mv7gsODQZ35A2W5YeliKU=; b=ccCdbmP1iVNYq1sIinMOvFNq7Z
	5Ws3kV4/pDuGGBDK+fdQLUVk+ltKdTIHK1cexJfPQfm0RLY5AGpNHUxvHeyINtnsrWKOCnEPkEpnf
	/87+PT4KrlpObweaDn1EdRwMLWwcowXCwmjXBak4yz/CzXIsyJobPXguVZ/NuR3RaY8SqIpyRqCKa
	mnXK8NBa7y8puV5tLge9uL6ZOMvVZxZHT+X71yLW2EqXm1tDU0usTkYbWPZfdQQ2XEzMq9KtekyrZ
	jThGU5Luroo89XoAtXBLo6Cm4jDT1jfdDDpITMNI6CJHH47vQOXu78Z0LdD2NFGdAPbNGmY1wsIcW
	eU588o6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioc9-00000005AxN-0ad2;
	Wed, 30 Dec 2026 08:00:53 +0000
Received: from smtpbguseast3.qq.com ([54.243.244.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioc5-00000005Awq-3pJc
	for linux-phy@lists.infradead.org;
	Wed, 30 Dec 2026 08:00:51 +0000
X-QQ-mid: zesmtpip3t1798617589t291a2a0c
X-QQ-Originating-IP: DuU3fLPx+wzKllZIhTB+eXeNEGs2Imbk5SO1y1QLdlo=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 30 Dec 2026 15:59:43 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 3707282159416491039
EX-QQ-RecipientCnt: 14
From: Xilin Wu <sophon@radxa.com>
Subject: [PATCH 0/2] phy: qcom: Keep the SC8280XP PCIe QREF supply enabled
 while in use
Date: Wed, 30 Dec 2026 15:59:42 +0800
Message-Id: <20261230-sc8280xp-pcie-qref-v1-0-82fab6b9f286@radxa.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDQAyE4VeRnBtYUxDxVaSHNZ228aDbTSuC+
 O6u7fEbmH8jRzY4ddVGGYu5zVNBfalIX3F6gu1eTBKkqeUa2LWVNqyJkxr4nfFggQ4SIbGRSOW
 YymjrL9rf/vbvMEI/Z4n2/QCtugwudgAAAA==
X-Change-ID: 20261230-sc8280xp-pcie-qref-2ecb2ae2a62a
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1285; i=sophon@radxa.com;
 h=from:subject:message-id; bh=tukgXbWhxL2eKqMtNzOG5PtshPMY8+te3lJnYdzTn1k=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkmOz8c5zXh1GS4fch05m4Zzi9blvKYzI6doylc+XKdW
 vW8jT+aOkpZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAEzEPpCRYXnzl0lTryY26T6+
 d3Wn1JVAw96eHZNqO74WNV5bGaIWto/hf9lNLfep+xkN1LdEnI5w7M5aXjHv42T2y4Vb3v57ezJ
 fjwEA
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MPI5HzS7e4/KKGrSh7P6uenVEN3eFsDSr+avMFxQPd3H5ZBOHv66QXA5
	cs6ghFU61HMuKG7kEwWsTuqpNciJGYUrq0vrgg3YJF08onRniAE94C6JGelhBstVdZMQhUA
	3nhArzmwce77EQLSKwLiEzi03/XnfVieraauUIt7yIDR4fCDhEHl/un9QrXi3Lk8dl/ua9a
	16BUJNgWuLxMQGWRVOcyFAl6gig+sQT6a9Jh3Zf375O07YxDT4ad+jbmPQdcE9ugLaVP7Ae
	FnJ0hOs9Vmga5lM6z1xKRN+xahx2/Mw86B/5ZbzhSJm4/hnsgfhIpXx/OyilQ5PLDIooQwZ
	av+k1d9AQSu9ekdIPW24ZTumdJP3ARBNqxP2cNXzmEmkbb+O5gKgwei+I47647PGkndrCro
	A5xEBXu7ary3+eIZJmwdRkE1e/QxlCCh5p7Oss6t+8ZmMaQBw74y6lmI70K1pKeQoIXOXcg
	9f0F1J4zA+MuYWDJVaZRT6fBkjTpLuVpmfpN025w5dHKcAEwLJKwwMRjCDpAqy4FciZMIVk
	FyciEMnXYmMKYz9AYSWDWvGFl7iZkXBnHI6UDdl/RR9ITeMZB264nCqXha2V7s/BPprjkWN
	EwIfU1W1vuNoTYCJw2QjAhY7hbi2eW1ZnfZIfFjOZ5nUM3ONlQEBR2cWIm5VI4Q1U38vRkZ
	kZauXIt05b/b2QRplE/Xn2OFWeCaoDQhzD24wd7xJjDcpmLD7knWh/b1q8VU8KrWXWU2rfb
	nq/kNwSIVtu9uKxoye0HpPp/z6HbJIVQkzQmONRMHPZ5Ul04pPFobdrvUeDj5Yl9Hgq6ZcO
	uN3FK7gnAmTIGRMzCfalQ2jJ4sYqydTI7tjI71FRFark4/EjzdxY5Bkx9y9EoG4B/OulEKP
	dUBNIcmFo0lxBcKYkUeWebGuiyWByFIqv8iX+TK5MkKO+Djn18CAaXKSaen7aGZsyXbWaLK
	vqOYT3xeS+n/KnxwsfwQPNXLXrd5ySnUoUnlFXZ0iV2s9o+fbeio7FlQwYS7YUGT9OEA=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_000050_449143_4BBFC24E 
X-CRM114-Status: UNSURE (   6.00  )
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

On SC8280XP, the PCIe reference clock circuitry shares VREG_L9D with
the USB0 PHYs on the boards covered by this series. If USB0 shuts down
first during reboot, the regulator can turn off while PCIe links are
still in ASPM L1.2. A link that cannot exit L1.2 can cause a completion
timeout followed by a fatal SError.

Use the existing three-supply regulator list for the SC8280XP PCIe
PHYs and describe VREG_L9D as their vdda-qref supply. The binding
already allows this property.

---
Xilin Wu (2):
      phy: qcom: qmp-pcie: Add QREF supply for SC8280XP PHYs
      arm64: dts: qcom: sc8280xp: Describe PCIe PHY QREF supply

 arch/arm64/boot/dts/qcom/sc8280xp-crd.dts                  |  3 +++
 arch/arm64/boot/dts/qcom/sc8280xp-huawei-gaokun3.dts       |  2 ++
 arch/arm64/boot/dts/qcom/sc8280xp-lenovo-thinkpad-x13s.dts |  3 +++
 arch/arm64/boot/dts/qcom/sc8280xp-microsoft-arcata.dts     |  3 +++
 arch/arm64/boot/dts/qcom/sc8280xp-microsoft-blackrock.dts  |  2 ++
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c                   | 12 ++++++------
 6 files changed, 19 insertions(+), 6 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261230-sc8280xp-pcie-qref-2ecb2ae2a62a

Best regards,
--  
Xilin Wu <sophon@radxa.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
