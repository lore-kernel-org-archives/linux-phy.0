Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8745606A31A
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 16:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2JsLl77t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpFCqtoh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+hwn1Gy1i8VWOhDgbpgIcSWx39resE+9g07VzPPrUFE=; b=2JsLl77tp6DZfa2h/m3XgwCALC
	kq7Mh6MUCJM9zLbBmsOKXm4sL7EJ3+3GXOMNtGcDfXsmXi1YaYz0c2M33nEuYw0yrcIcRZMT1pO4x
	2xOLo3Uxiv/ZtjpCCHCMVN1Bm/UDQ1/6xeGhtPQkMXl5ZJCel4p8T6/CwIWC2c2V4ZKlVXPhUqenI
	iVA8u18G4/XX0q/FZFyXg4iy3TLjugBs6U1vnjBudjcN9kbmjICxjkJTKSezl5O5Olqfj6mC5Hf7T
	UrOnewUDLCeioYD+AkvEvLngt9wWMe/NFHLWBK/vRIsy0BUsoiLw8DH9XCtbwre+malQjiLrVuECK
	jTwW7huA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPes-0000000Drmi-1xlh;
	Wed, 23 Dec 2026 16:57:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPer-0000000DrmX-3X0x
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 16:57:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D0DF407D9;
	Wed, 23 Dec 2026 16:57:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C06B81F000D9;
	Wed, 23 Dec 2026 16:57:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045065;
	bh=g8cm+cvaSkwivZ9lS77wU9rtXvEjjLUF/BoW0X52U50=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EpFCqtohdqClgKbMw/BXt6HgbWOw1HaCme+PqmhegAHbLIP/9xI9pmXSHNJZNGqg5
	 xgtV9uFCWlEGD7o9+9azWmFSVtM70PuED8b/ctmVP+TkB7nP1rIz0dLgtO3GvMDMW2
	 SnVBcraKdKp4v0CYvJ2sMSAj5c/ptAv+YCCIh0Dat7eQcQF0H3d//ASbPzygNfiy15
	 Jn636AhGiSGXI4cPX7Tj6wPJGpArc2VoRgCSjUSxhLoHAInmXCHN7R5NRzWtH8XsqO
	 IxnNFmsb5Aaien5wIXnhGp8IhPsw9Dj+l1DZMXzRM7PLcfBLzSRM4Ikswao+JQoQte
	 6wFPRkDUeKIIw==
Date: Wed, 23 Dec 2026 22:27:38 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Suyuan Wang <shyckless@gmail.com>, linux-phy@lists.infradead.org, 
	vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH] phy: xgene: Use devm_clk_get() for the optional clock
Message-ID: <ayv9eDwFw8tcBOII@debian>
References: <20261207-xgene-phy-v1-1-1ebfb7eedc49@gmail.com>
 <sashiko-outbox-254620@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-254620@kernel.org>
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBEZWMgMDcsIDIwMjYgYXQgMDU6MzU6NDBQTSArMDAwMCwgc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyB3cm90ZToKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtv
IEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0gW01l
ZGl1bV0gcGh5OiB4Z2VuZTogY2xrX3B1dCgpIG9uIGVuYWJsZWQgY2xvY2sgZHVlIHRvIHVuYmFs
YW5jZWQKPiAgIGNsa19wcmVwYXJlX2VuYWJsZSgpCgpTZWVtcyB2YWxpZC4KCi0gTWFuaQoKLS0g
CuCuruCuo+Cuv+CuteCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7gr40KCi0t
IApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
