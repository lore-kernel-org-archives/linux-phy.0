Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B39DB606A31A
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 05:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mUyzs8nU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4TdjY7mnsPZeDv0Lacn9/mreCZo0BloGHrt1LG+FFog=; b=mUyzs8nUIG8ZhdpyEo278crJC3
	MPYdEuSFxMyTWSu6iadPU8hmzjiF/+SY320K9TSLag0bwg6w+wdtCuARhyY0G/iJsVujPwYv7T3K7
	GvhUEbIKie5SPa8pTb4JqFvqQXe8CGW9eYb2xo1UhsgjUMYdjZYmcy6FAIpLXJ14ZscVBOXy5yVVS
	/y40cXYm/YFpVnVb7kJPGJZI/gs24k4yM6q4eWfdwmBTO3SzN8SybPu+Aae7Fkii8Bbi2jU75PWUb
	ME/MtX9s1NDGoy6nx/Kx870OtpGykNSqXuNTn+IE2nkyHqedixwse5A8/srQX0WRmKtIRA/a6vQ/a
	htpNRX/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsdm-00000009mvn-1Knz;
	Tue, 22 Dec 2026 05:42:26 +0000
Received: from smtpbgjp3.qq.com ([54.92.39.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsdi-00000009mtY-1NxJ
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 05:42:25 +0000
X-QQ-mid: zesmtpip3t1797918123tb848c9b9
X-QQ-Originating-IP: AobC/7jhMmHt5nKsw2XH1ps4s8wrubyc9pGjuMVlMeA=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 22 Dec 2026 13:42:02 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4379656784128421767
EX-QQ-RecipientCnt: 16
From: Xilin Wu <sophon@radxa.com>
Date: Tue, 22 Dec 2026 13:41:47 +0800
Subject: [PATCH v2 1/3] dt-bindings: phy: qcom,sc8280xp-qmp-usb43dp: Add
 Milos
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-milos-combo-phy-v2-1-b9c41cd57e46@radxa.com>
References: <20261222-milos-combo-phy-v2-0-b9c41cd57e46@radxa.com>
In-Reply-To: <20261222-milos-combo-phy-v2-0-b9c41cd57e46@radxa.com>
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
 Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1386; i=sophon@radxa.com;
 h=from:subject:message-id; bh=tOPi9k1BvZhC4JQCqgi0EpdrI/Una3BRPmJ4otDvxAs=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlavMvqSnQclRPFxGtWLqhmrdK82FjXwfkv0q75QtnNn
 C0fC9o6SlkYxLgYZMUUWRTiGeayV+ZeeypWqgczh5UJZAgDF6cATGTaY4Y/fGwyywK+2u3Od/L8
 +frOhKeFUz5YzT+3/03ghat/fRZpX2f4Kyd31vzrnqwPIX+ZG+7OX54cnv1wW+/3r6VqVXsM5x0
 4xwwA
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MCpIt8sC5WWoZaeP66xEf7Z1Mz6iuHaDYkxRPoKvy+FWNzhZDVO5mUY5
	cQNiU7dnf1Z+jCZi2d0CGakuNsHS866WCb80y4tItEy6PXldjipducziRc5MoP6wmfNjOJI
	y6V0aCeYBsXYFvvPNngYgOosVjpSaeDXkKKMXqO+3sE4n69DXFLdV0c9sUuRIDXx1S5TXvR
	/CRV8HQ3lPYq79diCq8O9AElvabiHS+Fl34SE1kW1zcB4fDv68AYaL5hpipN3cjm4fiHjNO
	nukvzCeNM/XX0wK87UIQxzHZeD0MlmfQiDPpKC4hyfrLrVx3+trowX4TFhKvsmmehLo7Q0y
	tcSDxPlXT1RYqOa5OQPsrqLN6PSyDB5Yy4lQ+Tly1/wO50eTccL5V2vmPVXuWuYSg91fRwH
	bfp/kvhVD0v5ljoPBpf3UPiaLL2SgyhxVa/vu6RFqzjPsEtl2KkWVoKGN6QVGfScG0XFTdz
	Bl0kZP6t+LN9f20bGFNN6pZepkRbtCQ2QGU7CRHgZAi3Bbyf+RiIfU+6Y0o7BgugYPRSuAZ
	Jop9HRTbGW2WrJYbKsNx7WVc/iXTpKmRF/gJ8clfJriKjz4zk0PspeHpsivP2nwCrCjAxVu
	o+tK0j2mmdJ5J0ztI0nL3vUAz8Fh6aBbw3yKAnPHAQn/u0Kyx7Hi3kBJnaMIBxMnko10tpU
	ZEKigPGb57bsy4uInyvzIx8GZTsmODI2ma04nX63miesr4U8aGcX+PWAwjipqlbUfRf8OKH
	JCjabS1eEboTgN0sFqWlOVpr6yZj9xbmgru+tPAtrCung5cphuSa17pn3+L6r/eHxOw5lRk
	zQsxz5ylTvQzj6UeClLgI83nGPOxu1/PdmyEzbLWPsdJCMUjM9aUTzf081Yj0HuvDCfTRc9
	m1tT+jhA/EyfYtGbClFFSlHp1LTU6pBXlCSkTx6mA/j4StIp+Ngj4YD7sOP5lh6xK2matCG
	6y+cb4lSLBxEi54adWApziJEXQadr+15Q7m6qsgP6qXBZcGOe+LiJyTFDngIItbU+osc=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_214222_919408_A35BB212 
X-CRM114-Status: UNSURE (   6.62  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the compatible for the QMP USB3/DP combo PHY found on Qualcomm Milos.
Require its power domain, which is controlled by the GCC USB3 PHY GDSC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 .../devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml
index 13e64fe510b8..92d21e87d229 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml
@@ -31,6 +31,7 @@ properties:
       - enum:
           - qcom,glymur-qmp-usb3-dp-phy
           - qcom,hawi-qmp-usb3-dp-phy
+          - qcom,milos-qmp-usb3-dp-phy
           - qcom,nord-qmp-usb3-dp-phy
           - qcom,sar2130p-qmp-usb3-dp-phy
           - qcom,sc7180-qmp-usb3-dp-phy
@@ -250,6 +251,7 @@ allOf:
             enum:
               - qcom,glymur-qmp-usb3-dp-phy
               - qcom,hawi-qmp-usb3-dp-phy
+              - qcom,milos-qmp-usb3-dp-phy
               - qcom,nord-qmp-usb3-dp-phy
               - qcom,sar2130p-qmp-usb3-dp-phy
               - qcom,sc8280xp-qmp-usb43dp-phy

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
