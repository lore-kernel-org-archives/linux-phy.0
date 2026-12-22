Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9895A606A338
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 08:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ImpGexhd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQd2CwmG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=efxeEfFM5atl2ylyjSOMeQFUDa1hnupclCWTmpEA/h0=; b=ImpGexhd+ijimTLLK4/r38bORE
	jTVy+LAzE9dgGZvS2Q7GfyEnIJZQtmY23Y2ozx0ih7zBY2Z7xeoLAEeiDPWcBnKx20/4ovAOr4RIA
	7J5B012hdJheTImYkQFPvseOF4b4hFzFr16uYOc160izKXrBEJm9s6/8Hw7Wr0xhs3vD9lSLGlUSB
	xXY4tSnPZhcMJX3eDT+fvE6E3LntoDtSPRrAa5PhZaH/3F9hyoHo6R5AqBN0UriSEuXU1uSJtRqiJ
	yS0ALtlkPZBIxBwaA3eilw9MIDUs5GYEmZLIEHw/1H+TYQLgkOA0yfDGyquXLWf340xqOkFs53r+1
	2F+pclig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvhb-0000000AAWg-1Rso;
	Tue, 22 Dec 2026 08:58:35 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvhZ-0000000AAWW-2t4Y
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 08:58:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CE8FA61D2C;
	Tue, 22 Dec 2026 08:58:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27AB91F000DE;
	Tue, 22 Dec 2026 08:58:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929912;
	bh=IvR1Qp4MvLZhUGqXIHb1BfISqrmtYBl9tTJeUqCDaUg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JQd2CwmGLb/GwB5+MiuGCZTQVWMAWWefllwX8iNeoFG+iPmSxSERNs/OBRYWOJLSx
	 GBWLXHUUl4xUT14YeMm0Ob5RfRtNmkmd50KIL3xzVHRu6lemZHFVOpAZdLase6eVm2
	 yIJLoJItjakA4ieAOUxmSjnzQ31tne+5GC4Y6oN/j2BbuqmAgHbrIzcqCLOsjnRSQG
	 4tgUo1DdyWdMT+giUFiKMZqSPexO8jQDHDznV2RGF9yDHjCTQR8seDDE2vt4c9G4sP
	 3LpDpnEUrz1ypHmMA+XLD3YaPIR1WQyLtvcSjSkOvRWAt2cJUQew4w+GGPo6yh1k2I
	 K44inAHo0kGMw==
Message-ID: <sashiko-outbox-284034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] phy: qcom: qmp-pcie-multiphy: Add vdda-qref supply
 on Nord
To: "Hariharan Sreedhar" <hariharan.sreedhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-2-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
 <20261222-nord-pcie-vdda-qref-v1-2-3c60d7d560c5@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 08:58:31 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBxY29tOiBxbXAtcGNp
ZS1tdWx0aXBoeTogbWlzc2luZyBGaXhlcyB0cmFpbGVyIGZvciBOb3JkCiAgdmRkYS1xcmVmIGJ1
ZyBmaXgKLS0KCmNvbW1pdCBkNzhkYmYzMWM3ZmE4NGJiMzY5NThkZmU2OWVhZTZiMzE5ZDRmYmQ4
CkF1dGhvcjogSGFyaWhhcmFuIFNyZWVkaGFyIDxoYXJpaGFyYW4uc3JlZWRoYXJAb3NzLnF1YWxj
b21tLmNvbT4KCj4gcGh5OiBxY29tOiBxbXAtcGNpZS1tdWx0aXBoeTogQWRkIHZkZGEtcXJlZiBz
dXBwbHkgb24gTm9yZAo+Cj4gVGhlIHJlZmVyZW5jZSBjbG9jayBvZiBldmVyeSBOb3JkIFBDSWUg
cG9ydCBpcyByb3V0ZWQgdGhyb3VnaCB0aGUgc2hhcmVkCj4gUVJFRiAocmVmZ2VuKSBibG9jay4g
VGhpcyBibG9jayBtdXN0IGJlIHBvd2VyZWQgZm9yIHRoZSByZWZjbGsgdG8gcmVhY2gKPiBhIHBv
cnQsIGV2ZW4gaWYgb25seSBvbmUgcG9ydCwgc3VjaCBhcyBQQ0llMCwgaXMgaW4gdXNlLgo+Cj4g
QWRkIHZkZGEtcXJlZiB0byB0aGUgcmVndWxhdG9yIGxpc3Qgb2YgZXZlcnkgTm9yZCBwb3J0IGNv
bmZpZ3VyYXRpb24gc28KPiB0aGF0IHRoZSBzdXBwbHkgaXMgdm90ZWQgZm9yIHdoaWNoZXZlciBw
b3J0IGlzIGJyb3VnaHQgdXAgYW5kIHRoZSByZWZjbGsKPiBpcyBnZW5lcmF0ZWQgZm9yIGFsbCBv
ZiB0aGVtLgo+Cj4gU2lnbmVkLW9mZi1ieTogSGFyaWhhcmFuIFNyZWVkaGFyIDxoYXJpaGFyYW4u
c3JlZWRoYXJAb3NzLnF1YWxjb21tLmNvbT4KCltTZXZlcml0eTogTG93XQpUaGlzIGZpeGVzIGEg
YnVnIGluIHRoZSBOb3JkIEdlbjV4MTYgUENJZSBtdWx0aS1QSFkgc3VwcG9ydCB3aGVyZQp2ZGRh
LXFyZWYgd2FzIG9taXR0ZWQgZnJvbSB0aGUgcGVyLXBvcnQgcmVndWxhdG9yIGxpc3RzLiAgU2hv
dWxkIHRoaXMKaW5jbHVkZToKCiAgRml4ZXM6IGUzOTdjODUwN2UzNiAoInBoeTogcWNvbTogcW1w
LXBjaWU6IEFkZCBOb3JkIEdlbjV4MTYgUENJZSBtdWx0aS1QSFkgc3VwcG9ydCIpCgotLSAKU2Fz
aGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjIy
LW5vcmQtcGNpZS12ZGRhLXFyZWYtdjEtMC0zYzYwZDdkNTYwYzVAb3NzLnF1YWxjb21tLmNvbT9w
YXJ0PTIKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXBoeQo=
