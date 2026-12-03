Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65950606A322
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 10:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0a7b6R6/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UY87+ABB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=11Cq1/mpaDgRV4WeuHSO/R4lCy/tFI4vprNa288iJWQ=; b=0a7b6R6/spX4i2I4qzFPSEVVJH
	oSulmxrUFqHc7lfizyHXOa0PDVY4K23hNtoiQFqIQZFZ7M2J2hm+4LG4DHA68h4SWCZJnBCwqnzPP
	8AheU90V0tNYrzz133ePUvOLp+ICS/EjmQVg58M1X08J5xTAOUq19M5GG7MQwfFrmVjJcoka8OyIJ
	q8bIioTBLMs9mcXTquOsGZg3WZJwtFx6wUOiPBAWWzb0AFOX/XwfffGWpHLq3GwM8Q0UHw43kXlka
	oBQ0tjazGG3rAtP/pqCK0Xrcku9jh4fMANKv4tGaweT3MpGvGK6+umxJ7xvNfFph4xmzx1krvBn/G
	CmSkhuaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4LT-0000000EDuG-2fwy;
	Thu, 03 Dec 2026 10:47:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4LP-0000000EDmI-3TTl
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 10:47:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F07A6447E1;
	Thu,  3 Dec 2026 10:47:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72DAE1F0089A;
	Thu,  3 Dec 2026 10:47:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796294838;
	bh=s9JkNUobCKMVQD5nUR35ZUAK1qRf/1lBXPBnD5wb4e8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UY87+ABBMbR0SI6vBxslM75DhFJ1n7yXK4jRWTmMl3b6u77OFALaW8Ng/Cukir7iV
	 vtfBuMkj9ZdfRSejSHJIl8LW00TmA7/GUzyDEvPilvLAhncFNZxcRuaaE2wpchu5pv
	 4nMmS6yeXhWYeLZpPOivp58p/vfFaVl3jgxjPRWergKxoRJOvlKSfbzqiMOZ0xB5YL
	 RQjC3IeWQNkYNHI9GcEpXnTNxwF6bjbJ2wYABr0+TQB5Us3hnss865We2evYP8806i
	 PtPOYYOthUEADHWOnuW/fEaZfbRNMscDhnFpa98YZrFcU9v2vSn459l1wFHM3IGMIh
	 5i5eNYKvqXfKQ==
Message-ID: <sashiko-outbox-247607@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 04/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261203-nord-drv-dt-v4-4-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-4-a899d23af07a@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 10:47:18 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIGR0LWJpbmRpbmdzOiBkaXNw
bGF5L21zbTogcWNvbSxub3JkLWRwdSBvcmRlcmVkIGFmdGVyIE5vcmQgTURTUwogIHJlZmVyZW5j
ZQotIFtMb3ddIGR0LWJpbmRpbmdzOiBkaXNwbGF5L21zbTogaW5hY2N1cmF0ZSBTTTg3NTAgRFBV
IGRlbHRhIGluIGNvbW1pdAogIG1lc3NhZ2UKLS0KCmNvbW1pdCAyNWU0YzAxMWY1NTA4NDFlMGM0
MDA4MTExYjM2OTJhZTg4ZDcyOTlkCkF1dGhvcjogTmFiaWdlIEFhbGEgPG5hYmlnZS5hYWxhQG9z
cy5xdWFsY29tbS5jb20+CgpkdC1iaW5kaW5nczogZGlzcGxheS9tc206IHFjb20sc204NjUwLWRw
dTogQWRkIFF1YWxjb21tIE5vcmQgU29jCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBxY29tLG5vcmQt
ZHB1IGNvbXBhdGlibGUgc3RyaW5nIHRvIHRoZSBTTTg2NTAgRFBVCmRldmljZXRyZWUgYmluZGlu
ZyBzY2hlbWEuCgo+IEFkZCBEUFUgKHYxMi4xKSBmb3IgUXVhbGNvbW0gTm9yZCBTb0Mgd2hpY2gg
aGFzIG5vdGljZWFibGUKPiBkaWZmZXJlbmNlcyBhZ2FpbnN0IFNNODc1MCAodjEyLjApOgo+ICAt
IEFkZGVkIERTUFAgYmxvY2tzCj4gIC0gQWRkZWQgSU5URjYtSU5URjEwIGFuZCByZW1vdmVkIElO
VEYxLElOVEYyIGFuZCBJTkY1Cj4gIC0gQWRkZWQgb25lIG1vcmUgRFAKCltTZXZlcml0eTogTG93
XQpJcyB0aGlzIGxpc3Qgb2YgZGlmZmVyZW5jZXMgYWdhaW5zdCBTTTg3NTAgYWNjdXJhdGU/Cgpz
bTg3NTBfaW50ZiBpbiBkcml2ZXJzL2dwdS9kcm0vbXNtL2Rpc3AvZHB1MS9jYXRhbG9nL2RwdV8x
Ml8wX3NtODc1MC5oCm9ubHkgZGVmaW5lcyBJTlRGXzAgdGhyb3VnaCBJTlRGXzMsIHNvIElOVEZf
NSAoc3BlbGxlZCBJTkY1IGhlcmUpIHdhcwpub3QgcHJlc2VudCBvbiBTTTg3NTAsIGFuZCBOb3Jk
IGFsc28gYWRkcyBJTlRGXzQgKHVzZWQgZm9yIERQMSBpbgpxY29tLG5vcmQtbWRzcy55YW1sKSBh
bG9uZ3NpZGUgSU5URl82IHRocm91Z2ggSU5URl8xMC4KClNpbWlsYXJseSwgc204NzUwX2RzcHAg
YWxyZWFkeSBkZWZpbmVzIGZvdXIgRFNQUCBibG9ja3MgKERTUFBfMCB0aHJvdWdoCkRTUFBfMyks
IHNvICJBZGRlZCBEU1BQIGJsb2NrcyIgaXMgaW1wcmVjaXNlIHdpdGhvdXQgbm90aW5nIHRoYXQg
aXQKYWRkcyBhZGRpdGlvbmFsIERTUFAgYmxvY2tzLgoKPiBkaWZmIC0tZ2l0IGEvRG9jdW1lbnRh
dGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvbXNtL3Fjb20sc204NjUwLWRwdS55YW1s
IGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvbXNtL3Fjb20sc204
NjUwLWRwdS55YW1sCj4gaW5kZXggYWEwY2YwZWM1YjkzZi4uNDMwZmEwMmQxOGE3MCAxMDA2NDQK
PiAtLS0gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvZGlzcGxheS9tc20vcWNv
bSxzbTg2NTAtZHB1LnlhbWwKPiArKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGlu
Z3MvZGlzcGxheS9tc20vcWNvbSxzbTg2NTAtZHB1LnlhbWwKPiBAQCAtMTksNiArMTksNyBAQCBw
cm9wZXJ0aWVzOgo+ICAgICAgICAgICAgLSBxY29tLGdseW11ci1kcHUKPiAgICAgICAgICAgIC0g
cWNvbSxrYWFuYXBhbGktZHB1Cj4gICAgICAgICAgICAtIHFjb20sbWlsb3MtZHB1Cj4gKyAgICAg
ICAgICAtIHFjb20sbm9yZC1kcHUKPiAgICAgICAgICAgIC0gcWNvbSxzYTg3NzVwLWRwdQo+ICAg
ICAgICAgICAgLSBxY29tLHNtODY1MC1kcHUKPiAgICAgICAgICAgIC0gcWNvbSxzbTg3NTAtZHB1
CgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHRoaXMgY29tbWl0IGJlIG9yZGVyZWQgYmVmb3JlIGNv
bW1pdCAiZHQtYmluZGluZ3M6IGRpc3BsYXkvbXNtOgpEb2N1bWVudCBOb3JkIE1EU1MiIHRvIGtl
ZXAgZHRfYmluZGluZ19jaGVjayBwYXNzaW5nIGFjcm9zcyB0aGUgc2VyaWVzPwoKVGhhdCBlYXJs
aWVyIGNvbW1pdCBhZGRzIHFjb20sbm9yZC1tZHNzLnlhbWwgd2l0aCBhbiBleGFtcGxlIG5vZGUg
dXNpbmcKY29tcGF0aWJsZSA9ICJxY29tLG5vcmQtZHB1Iiwgd2hpY2ggZmFpbHMgbWFrZSBkdF9i
aW5kaW5nX2NoZWNrIHVudGlsCnRoaXMgY29tbWl0IGFkZHMgdGhlIGNvbXBhdGlibGUgc3RyaW5n
IHRvIHFjb20sc204NjUwLWRwdS55YW1sLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBz
Oi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwMy1ub3JkLWRydi1kdC12NC0wLWE4OTlk
MjNhZjA3YUBvc3MucXVhbGNvbW0uY29tP3BhcnQ9NAoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxp
c3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
