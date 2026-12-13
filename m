Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEA4606A31D
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 09:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D0PvuYT4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIGlrqeW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MQUIcbQXSiBbBIMItFhmoDZbW+2Hxh3NORyguWSA4+c=; b=D0PvuYT4fbMgCiRZjylzRs3sh0
	Tz7w6MS4fYSIHHzWJbmzhudgGXWJl5I781VCIzWhyjeNieLJJ+bes+i0UZGbMHnTU1l8b3AFgR8Sh
	3yBN+eOLUb3krGqhhaneDIcZeZZH5orXx6KxCdvISQYZp3CDgP7OE/Dx0dfE4jPOumTCEPQqKgYt1
	JMomPJqENk8U8hyEOeCLL+Ewr7bUUrVLo7DYh9GNb3s5vweIejXdyBxFTKD09UQkXDNrlweCtQHrL
	kTz9snGDzzNDdziFGvfPBubVJHCegsawphX8LXGonBqEL8q55pCkBXO0Ynofl+ZFRuorTfQdWg/Wc
	JCsCtDdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfo9-00000004Pqt-1Y6J;
	Sun, 13 Dec 2026 09:23:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfo4-00000004Pqa-3gD8
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 09:23:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 61A71435A1;
	Sun, 13 Dec 2026 09:23:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF18D1F00936;
	Sun, 13 Dec 2026 09:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153828;
	bh=10y/WVhw15DDiJSCLIkkPULgcwbQJzF2vXKsyg2RfnA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TIGlrqeWCgXl5LXa7K0CoT7QhyfYIYCND7ABgsyVJTMuiLkEQlPC6jF5fu6Secuba
	 jekVJ2e0URQ2gWwvgjjIkciGKFTeimkVmXRWNRmquvca3HqP3XhINi3MQ9jt2bAbBa
	 ZKvowPaUBLuIj/cUo0pqaYpsczp3mC4yYt4eKgQSiP+X1UNHiybJ+X2Vh5GeR9cf92
	 YH2wVhp3vdgcgqcDUXRBVY59lyHTQ/fOySpFp0Yu5aDqeAFTpFbBeLWqhqysugDUtr
	 Q/uzYI8k+mWt3VrUBMehrmtm8ux8CLJ0wMbIuWdoQpkZ3vrJjJrZV7X88MrLI8JtC3
	 vmlEKXgtoV9og==
Message-ID: <sashiko-outbox-266550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] phy: mediatek: xsphy: Add a BC1.2 detection submode
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261213-aries-usb-v1-4-6760cea7bdb0@yahoo.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
 <20261213-aries-usb-v1-4-6760cea7bdb0@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 09:23:47 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBtZWRpYXRlazog
eHNwaHk6IEJDMS4yIG1vZGUgc2tpcHMgSURESUcgYW5kIHJlcGVhdGVyCiAgdXBkYXRlcwotLQoK
Y29tbWl0IGVjZTVjNGU5ZTAzZTI4MGEyNDM3ODk0Y2U5NTgyNDI1OGY3MGY3OTgKQXV0aG9yOiBW
ZW5rYXQgWWFkbGFwYXRpIDx2ZW5rYXQueWFkbGFwYXRpQHlhaG9vLmNvbT4KCnBoeTogbWVkaWF0
ZWs6IHhzcGh5OiBBZGQgYSBCQzEuMiBkZXRlY3Rpb24gc3VibW9kZQoKVGhpcyBjb21taXQgYWRk
cyB0aGUgUEhZX1VTQl9ERVZJQ0VfQkMxMiBzdWJtb2RlIGZvciBQSFlfTU9ERV9VU0JfREVWSUNF
CmFuZCBoYW5kbGVzIGl0IGluIHRoZSBNZWRpYVRlayBYUy1QSFkgZHJpdmVyIGJ5IGVuYWJsaW5n
IFAyQTZfUkdfQkMxMV9TV19FTgpvbiBVU0IyIHBvcnRzLCBjbGVhcmluZyBpdCBvbiBvdGhlciBt
b2RlIGNoYW5nZXMuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9tZWRpYXRlay9waHktbXRr
LXhzcGh5LmMgYi9kcml2ZXJzL3BoeS9tZWRpYXRlay9waHktbXRrLXhzcGh5LmMKPiBpbmRleCA0
YzJkYjQ5N2E4ZjgwLi4wOTFkMjVjODlkMGQ1IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5L21l
ZGlhdGVrL3BoeS1tdGsteHNwaHkuYwo+ICsrKyBiL2RyaXZlcnMvcGh5L21lZGlhdGVrL3BoeS1t
dGsteHNwaHkuYwo+IEBAIC00NzEsNiArNDcxLDE1IEBAIHN0YXRpYyBpbnQgbXRrX3BoeV9zZXRf
bW9kZShzdHJ1Y3QgcGh5ICpwaHksIGVudW0gcGh5X21vZGUgbW9kZSwgaW50IHN1Ym1vZGUpCj4g
IAlzdHJ1Y3QgbXRrX3hzcGh5ICp4c3BoeSA9IGRldl9nZXRfZHJ2ZGF0YShwaHktPmRldi5wYXJl
bnQpOwo+ICAJaW50IHJldDsKPiAgCj4gKwlpZiAobW9kZSA9PSBQSFlfTU9ERV9VU0JfREVWSUNF
ICYmIHN1Ym1vZGUgPT0gUEhZX1VTQl9ERVZJQ0VfQkMxMikgewo+ICsJCWlmIChpbnN0LT50eXBl
ICE9IFBIWV9UWVBFX1VTQjIpCj4gKwkJCXJldHVybiAtRUlOVkFMOwo+ICsKPiArCQltdGtfcGh5
X3NldF9iaXRzKGluc3QtPnBvcnRfYmFzZSArIFhTUF9VU0JQSFlBQ1I2LAo+ICsJCQkJIFAyQTZf
UkdfQkMxMV9TV19FTik7Cj4gKwkJcmV0dXJuIDA7Cj4gKwl9CgpbU2V2ZXJpdHk6IE1lZGl1bV0K
RG9lcyB0aGlzIGVhcmx5IHJldHVybiBsZWF2ZSBYU1BfVTJQSFlEVE0xIGFuZCBpbnN0LT5yZXBl
YXRlciBvdXQgb2Ygc3luYwp3aXRoIHBoeS0+YXR0cnMubW9kZT8KCk9uIGEgMCByZXR1cm4sIHBo
eV9zZXRfbW9kZV9leHQoKSBzZXRzIHBoeS0+YXR0cnMubW9kZSB0bwpQSFlfTU9ERV9VU0JfREVW
SUNFLiAgU2tpcHBpbmcgcGh5X3NldF9tb2RlX2V4dChpbnN0LT5yZXBlYXRlciwgLi4uKSBhbmQK
dTJfcGh5X2luc3RhbmNlX3NldF9tb2RlKCkgbWVhbnMgZW50ZXJpbmcgUEhZX1VTQl9ERVZJQ0Vf
QkMxMiBmcm9tClBIWV9NT0RFX1VTQl9IT1NUIGxlYXZlcyB0aGUgb2xkIElERElHIGFuZCByZXBl
YXRlciBzdGF0ZSBpbnRhY3QuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNo
aWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjEzLWFyaWVzLXVzYi12MS0wLTY3NjBjZWE3YmRiMEB5
YWhvby5jb20/cGFydD00CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1waHkK
