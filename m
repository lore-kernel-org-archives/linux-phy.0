Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8864E606A330
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 09:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WRDPObtf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBJuRhCj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Bl3sBIXbOkDTwAvSdI4Gn1X9AlyErW8M3GjmXd4Dwx0=; b=WRDPObtfqSPUPvRdyfiIMXsiFJ
	g4iRIHrLimxADnV+gnhcb6dh+O2xCt+qLr832UYg+KLLu0NPSq4J8VgX/CqTy4AtPPqBVqIA275dj
	VF7KNPFQXrbuQODnERgn3ew9HfxWl+6aoTa8T2HPIPFbEV2+8bsWMYKRVCy3bh3AmsrZQIafYzEgD
	8uSLC48pPCO6+/AbD3LOWrjGtKpjfktsHVn38jVhr2gTmPKe6bIs4Ir6p30SEuQww9XJozkHQRQKn
	L0iXGzLmtj3JgXg2Rlk1hwyGU8Kz4ixV6GvwMGjzImH9H61VQtkfpSNC3xHNXUOQpDbzgLg5H+l91
	0Jwt2RPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxWL-00000003uZP-1GuC;
	Mon, 30 Nov 2026 09:18:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxWK-00000003uZC-0CBI
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 09:18:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 868C144D39;
	Mon, 30 Nov 2026 09:17:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26EBC1F00925;
	Mon, 30 Nov 2026 09:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796030278;
	bh=7Q1XInt/044ipJOTDXbbtYywpyD+C1EfFlIa7ry4ot8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BBJuRhCjBnWtPDjLBoJcPYZrJ1C+MZhEiO7s1FUVWiLmSkPT6MDDS+rWXvdT+VYM8
	 xzmQzxip4TSPaBKRIwybxP8JqhjxCyfcpGS7uIQsJbR9iB7NoIs6F3rbd9+e9pPCcx
	 0c0OEvKuURoK2gekXFjbISIqHtBBebOEOgDOCA4L1W0nS/L4feXMOaIojyQc7jJ/lh
	 t3T9TY+1sRpmQGpZQe5jTWNcDQPye2gfg9dKfZaryFAzQrJ/EIX4tP0TjvoKuTUsZ2
	 4SCz5lVvZPHE9eBQ33RJ5kv9BE4Bz1QsmE+pfcDWu1qm548LzIA7SmzGvEjFJTAQRQ
	 1Eu9sAFnNn4pQ==
Date: Mon, 30 Nov 2026 14:47:49 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Arnd Bergmann <arnd@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kees Cook <kees+treewide@kernel.org>, linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
	Sasha Levin <sashal@kernel.org>
Subject: Re: [PATCH] phy: qcom-uniphy: avoid build failure from duplicate
 PHY_TYPE_PCIE
Message-ID: <aw0_K4U01ql91MmC@debian>
References: <20261124105939.1440586-1-arnd@kernel.org>
 <179579549935.13164.15609895718346972637.b4-reply@b4>
 <ad645fc2-9b2f-49ba-98c2-8ccda8899e18@app.fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ad645fc2-9b2f-49ba-98c2-8ccda8899e18@app.fastmail.com>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBOb3YgMjcsIDIwMjYgYXQgMDc6Mjk6MDBQTSArMDEwMCwgQXJuZCBCZXJnbWFubiB3
cm90ZToKPiBPbiBGcmksIE5vdiAyNywgMjAyNiwgYXQgMTc6MDQsIE1hbml2YW5uYW4gU2FkaGFz
aXZhbSB3cm90ZToKPiA+IE9uIDIwMjYtMTEtMjQgMTE6NTkgKzAxMDAsIEFybmQgQmVyZ21hbm4g
d3JvdGU6Cj4gPj4gRnJvbTogQXJuZCBCZXJnbWFubiA8YXJuZEBhcm5kYi5kZT4KPiA+PiAKPiA+
PiBCb3RoIHRoZSBEVC1iaW5kaW5nIGFuZCB0aGUgZHJpdmVyIGRlZmluZSBhIFBIWV9UWVBFX1BD
SUUgY29uc3RhbnQsCj4gPj4gd2hpY2ggY2xhc2hlcyBhdCBjb21waWxlIHRpbWU6Cj4gPj4gCj4g
Pj4gSW4gZmlsZSBpbmNsdWRlZCBmcm9tIGluY2x1ZGUvbGludXgvcGh5L3BoeS5oOjI1LAo+ID4+
ICAgICAgICAgICAgICAgICAgZnJvbSBkcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS11bmlw
aHktcGNpZS0yOGxwLmM6MTU6Cj4gPj4gaW5jbHVkZS9kdC1iaW5kaW5ncy9waHkvcGh5Lmg6MTU6
MzM6IGVycm9yOiBleHBlY3RlZCBpZGVudGlmaWVyIGJlZm9yZSBudW1lcmljIGNvbnN0YW50Cj4g
Pj4gICAgMTUgfCAjZGVmaW5lIFBIWV9UWVBFX1BDSUUgICAgICAgICAgIDIKPiA+PiAgICAgICB8
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXgo+ID4+IGRyaXZlcnMvcGh5L3F1YWxj
b21tL3BoeS1xY29tLXVuaXBoeS1wY2llLTI4bHAuYzo0Nzo5OiBub3RlOiBpbiBleHBhbnNpb24g
b2YgbWFjcm8gJ1BIWV9UWVBFX1BDSUUnCj4gPj4gICAgNDcgfCAgICAgICAgIFBIWV9UWVBFX1BD
SUUgPSAxLAo+ID4+ICAgICAgIHwgICAgICAgICBefn5+fn5+fn5+fn5+Cj4gPj4gZHJpdmVycy9w
aHkvcXVhbGNvbW0vcGh5LXFjb20tdW5pcGh5LXBjaWUtMjhscC5jOjEyNzoyNzogZXJyb3I6ICdQ
SFlfVFlQRV9QQ0lFX0dFTjInIHVuZGVjbGFyZWQgaGVyZSAobm90IGluIGEgZnVuY3Rpb24pOyBk
aWQgeW91IG1lYW4gJ1BIWV9UWVBFX1BDSUUnPwo+ID4+ICAgMTI3IHwgICAgICAgICAucGh5X3R5
cGUgICAgICAgPSBQSFlfVFlQRV9QQ0lFX0dFTjIsCj4gPj4gICAgICAgfCAgICAgICAgICAgICAg
ICAgICAgICAgICAgIF5+fn5+fn5+fn5+fn5+fn5+fgo+ID4+ICAgICAgIHwgICAgICAgICAgICAg
ICAgICAgICAgICAgICBQSFlfVFlQRV9QQ0lFCj4gPj4gZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5
LXFjb20tdW5pcGh5LXBjaWUtMjhscC5jOjEzNToyNzogZXJyb3I6ICdQSFlfVFlQRV9QQ0lFX0dF
TjMnIHVuZGVjbGFyZWQgaGVyZSAobm90IGluIGEgZnVuY3Rpb24pOyBkaWQgeW91IG1lYW4gJ1BI
WV9UWVBFX1BDSUUnPwo+ID4+ICAgMTM1IHwgICAgICAgICAucGh5X3R5cGUgICAgICAgPSBQSFlf
VFlQRV9QQ0lFX0dFTjMsCj4gPj4gICAgICAgfCAgICAgICAgICAgICAgICAgICAgICAgICAgIF5+
fn5+fn5+fn5+fn5+fn5+fgo+ID4+ICAgICAgIHwgICAgICAgICAgICAgICAgICAgICAgICAgICBQ
SFlfVFlQRV9QQ0lFCj4gPj4gCj4gPj4gTm90aGluZyB1c2VzIHRoZSBkZWZpbml0aW9uIGluIHRo
ZSBkcml2ZXIsIHNvIGp1c3QgcmVtb3ZlIGl0Lgo+ID4+IAo+ID4+IEZpeGVzOiBiMjhlZWNjODkz
OTkgKCJpbmNsdWRlOiBsaW51eDogcGh5OiBBZGQgcGh5IGF0dHJpYnV0ZSAidHlwZSIgYW5kIGFz
c29jaWF0ZWQgaGVscGVycyIpCj4gPj4gU2lnbmVkLW9mZi1ieTogQXJuZCBCZXJnbWFubiA8YXJu
ZEBhcm5kYi5kZT4KPiA+Cj4gPiBSZXZpZXdlZC1ieTogTWFuaXZhbm5hbiBTYWRoYXNpdmFtIDxt
YW5pdmFubmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbT4KPiAKPiBGV0lXLCB0aGlzIGlz
IGFscmVhZHkgZml4ZWQgaW4gbGludXgtbmV4dCBieSA5MGQ2MjYzZTg2N2IgKCJwaHk6IHFjb206
Cj4gdW5pcGh5LXBjaWUtMjhscDogUmVuYW1lIHRoZSBQSFkgdHlwZSBlbnVtIHZhbHVlcyIpLCB3
aGljaCByZW5hbWVzCj4gdGhlIGNvbnN0YW50cyBpbnN0ZWFkIG9mIHJlbW92aW5nIHRoZW0uIEkg
YXNzdW1lIHdlJ2xsIGxlYXZlIGl0IGF0IHRoYXQKPiB2ZXJzaW9uLgo+IAoKQWggb2theS4gSSds
bCBkcm9wIHRoaXMgcGF0Y2ggZnJvbSBwdyB0aGVuLiBUaGFua3MhCgotIE1hbmkKCi0tIArgrq7g
rqPgrr/grrXgrqPgr43grqPgrqngr40g4K6a4K6k4K6+4K6a4K6/4K614K6u4K+NCgotLSAKbGlu
dXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
