Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC78606A687
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 10:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aiZhhRkk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehK4Aa3d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8lgreix4MAE6rTSk7nhv8yG6DROR2RYH1dPIuXeNlpw=; b=aiZhhRkknAuyd0dSdxGrZViTgc
	IulDxjzbjlUzgGJqkeyQEaQfqsQUi/cIik1A4H3chmFPnAH2aqA9ho0ILr52ewdRFAI/w3pYpM9dx
	N1NTcQNjzpMLvjpBNS4uoqjxE8/MOZbNkXIJmBzAFeFdqqYqCE8XTjN35DU5IItRhXhPUJEJsdHHO
	zp0yLuKy9jmfwitZkrDlIQrZ5S8Sjs+vAHRiiEV7l4IuaElaMqijDZwkyScyF6dnqqcIyGAec/fAs
	YKBxcLhS9S2Ux7sVTdGtgSXW20ARp5nxZo+YbqTCGr7gBLyuXw+lt1/tL+4Mk8iUDeCDyo+5FBKYn
	iiiqi/Ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxlM-00000000P5T-0HYS;
	Fri, 11 Dec 2026 10:22:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxlL-00000000P53-0z1A
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 10:22:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0413F41173;
	Fri, 11 Dec 2026 10:22:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D9C21F0093B;
	Fri, 11 Dec 2026 10:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984522;
	bh=9x1KEvyTr25o7CxKSSEqp+Lbm4cAevJuUOW7lMYLy4s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ehK4Aa3dmFMtCirJX4fePj09r/vDf0RlTbYIBLPJ8+bIwWkm5xNt6bjZuEncDURdN
	 Vzs5OwFWraIryo+phKl3a0Tr3c4EKk/tQ8LW76m/GbRXd5lezI+lrA+OKZksZDuSDy
	 Xmfnbo1VT1ff4ut+TCdyzZ9BJe8IquzD3LgtI1lz/MPbJ9kBfkNRZs9FBbrswOzTg6
	 UTnAx5V+e1/jzpmbjrz6JoVrV2QooA9FJVxws6HKesIg3lclKoZXcUrilEQlRO/+8C
	 RislntZyN+45esINQYlaTUv1SXQZIJDbSGKv3WJTJ+rnPM2/8XOrc8lKZwnHBdBzV7
	 yhO8TKPghuO3w==
Date: Fri, 11 Dec 2026 11:21:59 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Robert Foss <rfoss@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Suresh Vankadara <svankada@qti.qualcomm.com>, 
	Vikram Sharma <vikram.sharma@oss.qualcomm.com>, linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-media@vger.kernel.org, 
	Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH v6 0/3] Add Qualcomm Hawi I2C CCI and Hawi/Maili CSI-2
 PHY support
Message-ID: <axvOb62fyCDvyDDK@zenone.zhora.eu>
References: <20261127-hawi-maili-camss-v6-0-0f4844eb63b3@oss.qualcomm.com>
 <axsfJb5rWPxZR3gG@zenone.zhora.eu>
 <4613a89a-82d1-4616-928c-018525536d68@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <4613a89a-82d1-4616-928c-018525536d68@oss.qualcomm.com>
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nihal,

On Fri, Dec 11, 2026 at 10:54:58AM +0530, Nihal Kumar Gupta wrote:
> On 11-12-2026 03:23, Andi Shyti wrote:
> >> Hangxiang Ma (2):
> >>       dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible
> >>       phy: qcom-mipi-csi2: Add Hawi support
> >>
> >> Nihal Kumar Gupta (1):
> >>       dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi and Maili compatibles
> > I'm sorry for the very late reply. May I please ask you to rebase
> > this series on top of the latest i2c/i2c.
> 
> Patch 1: the I2C patch, applies cleanly on the latest i2c/i2c branch.
> 
> The other two PHY patches conflict because they were rebased on linux-next,
> which includes the KNP PHY patches.
> 
> Would it be easier for you to pick patch 1 from the existing series, or
> should I resend only patch 1 rebased on i2c/i2c?

please send everything together, so that we keep them grouped.

Thanks,
Andi

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
