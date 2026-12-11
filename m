Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1C2606A33E
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 14:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qkh0VYEh;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=EYNi+OYY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HZ7VU161dnIneMfE3zpv/GDroc1RqngHFFkR+EXt+qA=; b=Qkh0VYEhoKfbIWauXHFRRV/ZiS
	a3mHFGHMk9fCM9tYNas+dIylz/q8vnnotzC9UqNl6Djh/+ght2e/FzDDObA/odjg+tByOcRJ62sWe
	WlbiJwQlyanGjPhpPpDBYdwM6+SfjaQ/Ivxogx8HsCRIymNbcweTdRctQgoNeV6e4Xb4G6wrkG2J5
	7Nmb+JkbINqwJRRYg/N1UAaubIhSXjrHhV0gdaguFxfZee+h8qkRfkLSTGxbDYi3587iwWWXPJilE
	d+RKvn98zpSoDmZ1hcr0Hh2UdFrZBQ3lmIeBHZeD6iAQJbKNljYbnbnf9mBUxnbF6aJBQlBV7H7im
	une+F7PA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1DS-00000000udH-25VD;
	Fri, 11 Dec 2026 14:03:18 +0000
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1DP-00000000ucq-1AVk
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 14:03:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=W3a9
	V2V9X8o9PamLCGRVNg58pk5MfSJh+GBtgZ19lHg=; b=EYNi+OYY4qGCwLOerNau
	Ul4ljd5E0rWN22RS2XlaMrOPe3pIOtvNdsxfxL9iEX3XviSMreVnwK1O511u4Fcq
	nYhuB5fscr+tksdBB75B6kFK51tVfRd2mOaAkADP4So2YjdAbPUEMof8q/A4mjYn
	9U5T3YOQS5nqxGjAk7YCtp4W6QdsoF2/E/Uee5/bo+9l4Lf9evlEI71vbO7horPR
	IAQsltnQfFqkNx5FL40mgUa3wryyLsmtSS0gy71tZV0aFJYue5/QcexAADneveYB
	PFiB53h1by1WT0aSh+OzuBBHR31iLIJ/K0iCT30hyvyqw9Z75xgf9w9FwjVcSrVU
	zQ==
Received: (qmail 1428653 invoked from network); 11 Dec 2026 15:03:12 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 11 Dec 2026 15:03:12 +0100
X-UD-Smtp-Session: l3s3148p1@K7MXJ1xixL0ujnvP
Date: Fri, 11 Dec 2026 15:03:12 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Suresh Vankadara <svankada@qti.qualcomm.com>,
	Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
	linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
	Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v7 1/3] dt-bindings: i2c: qcom,i2c-cci: Add Hawi
 compatible
Message-ID: <axwCoJDG7T8aLs_q@shikoro>
References: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
 <20261211-hawi-maili-camss-v7-1-708d817d7e59@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211-hawi-maili-camss-v7-1-708d817d7e59@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_060315_629538_12C466A7 
X-CRM114-Status: UNSURE (   6.13  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 06:06:21PM +0530, Nihal Kumar Gupta wrote:
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> Document the Camera Control Interface (CCI) compatible for the Qualcomm
> Hawi platform. Like other recent platforms it requires two clocks, so
> add it to the corresponding clocks constraint as well.
> 
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Applied to my for-andi branch, thanks!


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
