Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C75606A69B
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 22:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rMqk2AsZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPQHaYag
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=va3yLlNEI/XbZbKwrqi8QTqqx2belGzsOLsfoX+yKc0=; b=rMqk2AsZTy/vvWxq9YgHYYp1Yl
	APcM9Fr5PjvEwRWiegPZpcUDz70DYBSCgdLuiwi/de/FgDHaoGqV+j7Mz97WspbFa8DeEZN6lIO01
	178Qochc/tu7JvSvWjPB6PyyLVb3RQrj99aYJ0TKp3dyH4kp+CaM3UBIFsVoRhS2u1BOghRMtI2Xd
	/2pmGqTB5tx+mmRvOmSdJ/LnHl7dXTSarv6hDwDU1xjioHPiQFtjxQtazcGqenGkdTxVUEcSMwZuj
	sd7P+OHzCnJAI8kQesrWaPkFs10j+gDywcHxh4TwcoSR8MYocMglETyWzoMxAJE13dGZAu8BsVGwC
	Bh92r78w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsSo-0000000CuB1-26rg;
	Wed, 02 Dec 2026 22:06:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsSn-0000000CuAY-2RCG;
	Wed, 02 Dec 2026 22:06:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F2CF942353;
	Wed,  2 Dec 2026 22:06:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C991F008A0;
	Wed,  2 Dec 2026 22:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796249168;
	bh=+HUxNxkzWy2tvKeuBb+0ZF565FrET/SlnjxBEah1OV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gPQHaYagdhuVDh7rceqH3ZPmVWOToeSTeoZ8ctjxvA8rVYjUiOR5TSeGMPT4Pz7yR
	 qHUJE7jezY/caVFZlmzl8Lm7PhTdrahLmEMr3VesFJ1TIhf9UdSNNOGVXsOMfJYdYD
	 cRCVzzPvwDLKN3MXcnJCsgm/AnFZycTI38Cp2BTBkf+1L/4Hk0mgONFP1DAXX8/iJ6
	 C4c9wJRO5cL3nQujXOqFv8/EM3W7oJmAvPHtgqE06+3YDM+IQj3kA/b95CyWG9nr0l
	 7EtYMAVDitLELhnZVckkKa3LurMPqRYfW6TUoakmplAG/lDmLAYxSUB/xSrVP3cl2f
	 ZPWdE22vptSVA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Georgi Djakov <djakov@kernel.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-scsi@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v4 00/12] Add initial support for Qualcomm Halliday and Samsung Galaxy XR
Date: Wed,  2 Dec 2026 16:05:53 -0600
Message-ID: <179624915638.215017.8843952533107463154.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 30 Nov 2026 13:46:14 +0000, Stanislav Aleksandrov wrote:
> This series introduces initial Devicetree support for the Qualcomm Halliday
> (SXR2250P / Snapdragon XR2+ Gen 2) and the Samsung Galaxy XR headset
> (board compatibles "samsung,xrvst2-rev22" and "samsung,xrvst2-rev25").
> 
> With this DT and the driver series, the headset boots to an initramfs
> with a shell over USB NCM.
> 
> [...]

Applied, thanks!

[08/12] dt-bindings: firmware: qcom,scm: Document Halliday SCM
        commit: 56215dd70c784aab4d18642fc12f78f214216759

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
