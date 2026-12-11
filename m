Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9444606A336
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 08:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ezze1zWy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/R+uZlj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y7Ro7e3ygqdBmMVyB494hHLHqs1vbuPw1HHQLc+qjT4=; b=Ezze1zWydMlb1mlciZqcOMAp9J
	fdhVpDc/F9kFBlerDEE31siOQqD9Tr+Z3JkvKGN8DBaTLB432TyFZIZ6WrZXmYVzgHtRG5VgX7adK
	mPa3id7pTXwO9kuKgcgVMBr0cBbfZkpayypdOAe+6QzzS0FfTeGx8/Jfam9iTJLWexZf7ldxxFRzw
	aEDUirVFtU2fpPSYbZ73T+EmpyyxpfXNj125wsbbVXz+LozPRugxqX4JajUWrPR0Z9dSW3pYNCaTu
	gBajOq5p8moqNCluXyKV002aPomyFNQNoN9IH20pPDA/1PDV+iHZZhARjbidbYzoNphJ0kKDOh8Ye
	iqzfX+jA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbw3t-000000004ki-21ip;
	Fri, 11 Dec 2026 08:33:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbw3s-000000004k2-1JEm
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 08:33:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 183C240DA4;
	Fri, 11 Dec 2026 08:33:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F7811F00A04;
	Fri, 11 Dec 2026 08:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796977984;
	bh=58W856WbcLaoKTgq8VkbjOXiUYeyWIoONq6EDXXEdpM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d/R+uZlj3RP22XUnqOr5L4NH1q0zU8EnajC8X2kxHJgGU1cNnBTt6LCYybw/uq4oT
	 4wfuoBNbrQQu1ol7qwcQAqexo98XHb5pW4fuPJRWcsBB1VaeTG4vMo9TdxdFdobEAU
	 oG3YrNjxyQvwB6UbgDvkJstsICYTwzC84vtMGSl0V/uacqmVk2yJjLkfSmQf2sWkYM
	 D84W+YBTx81Eki0UgPP4k8XNUMUt7plWPHSxqR+eZlzx+XLyOy0sZ74rVFeIvy7lJ1
	 v8FRwEAgEdJ4U71kFCrbOGZjNzNiHmwzFFtJYz5ICLjRqPcDh08QogOo5xp/llOoEX
	 uSkDUboynwE1Q==
Message-ID: <sashiko-outbox-262886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3 DON'T MERGE] arm64: dts: rockchip: rk3588: add
 PCIe3 PHY ref_alt clocks
To: "Shawn Lin" <shawn.lin@rock-chips.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261211080311.4020096-4-shawn.lin@rock-chips.com>
References: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
 <20261211080311.4020096-4-shawn.lin@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 08:33:03 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gYXJtNjQ6IGR0czogcm9j
a2NoaXA6IHBjaWUzMHBoeSByZWZfYWx0IGNsb2NrcyBlbmFibGVkCiAgdW5jb25kaXRpb25hbGx5
Ci0tCgpjb21taXQgZDAzY2EwYzYxMTUwZDkxM2RjYTkxODY3MGRjZjQ4ZDI1OWYxYmY3MgpBdXRo
b3I6IFNoYXduIExpbiA8c2hhd24ubGluQHJvY2stY2hpcHMuY29tPgoKYXJtNjQ6IGR0czogcm9j
a2NoaXA6IHJrMzU4ODogYWRkIFBDSWUzIFBIWSByZWZfYWx0IGNsb2NrcwoKVGhpcyBjb21taXQg
YWRkcyB0aGUgUEhZMC9QSFkxIHJlZl9hbHRfY2xrIGdhdGVzIHRvIHRoZSBSSzM1ODggcGNpZTMw
cGh5Cm5vZGUgYW5kIGxvd2VycyB0aGUgYXNzaWduZWQgUFBMTCByYXRlIGluIGNydSB0byAxMDAg
TUh6LgoKPiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9yb2NrY2hpcC9yazM1ODgt
ZXh0cmEuZHRzaSBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTg4LWV4dHJhLmR0
c2kKPiBpbmRleCAyYmNmMzBkOGEzMzhkLi4zNDE3MDhiNWI4YzIzIDEwMDY0NAo+IC0tLSBhL2Fy
Y2gvYXJtNjQvYm9vdC9kdHMvcm9ja2NoaXAvcmszNTg4LWV4dHJhLmR0c2kKPiArKysgYi9hcmNo
L2FybTY0L2Jvb3QvZHRzL3JvY2tjaGlwL3JrMzU4OC1leHRyYS5kdHNpCj4gQEAgLTY2Myw4ICs2
NjMsMTEgQEAgcGNpZTMwcGh5OiBwaHlAZmVlODAwMDAgewo+ICAJCWNvbXBhdGlibGUgPSAicm9j
a2NoaXAscmszNTg4LXBjaWUzLXBoeSI7Cj4gIAkJcmVnID0gPDB4MCAweGZlZTgwMDAwIDB4MCAw
eDIwMDAwPjsKPiAgCQkjcGh5LWNlbGxzID0gPDA+Owo+IC0JCWNsb2NrcyA9IDwmY3J1IFBDTEtf
UENJRV9DT01CT19QSVBFX1BIWT47Cj4gLQkJY2xvY2stbmFtZXMgPSAicGNsayI7Cj4gKwkJY2xv
Y2tzID0gPCZjcnUgUENMS19QQ0lFX0NPTUJPX1BJUEVfUEhZPiwKPiArCQkJIDwmY3J1IENMS19Q
SFkwX1JFRl9BTFRfUD4sIDwmY3J1IENMS19QSFkwX1JFRl9BTFRfTT4sCj4gKwkJCSA8JmNydSBD
TEtfUEhZMV9SRUZfQUxUX1A+LCA8JmNydSBDTEtfUEhZMV9SRUZfQUxUX00+Owo+ICsJCWNsb2Nr
LW5hbWVzID0gInBjbGsiLCAicGh5MF9yZWZfYWx0X3AiLCAicGh5MF9yZWZfYWx0X20iLAo+ICsJ
CQkgICAgICAicGh5MV9yZWZfYWx0X3AiLCAicGh5MV9yZWZfYWx0X20iOwoKW1NldmVyaXR5OiBN
ZWRpdW1dCldpbGwgbGlzdGluZyBhbGwgZm91ciByZWZfYWx0IGNsb2NrcyBoZXJlIGNhdXNlIHBo
eS1yb2NrY2hpcC1zbnBzLXBjaWUzIHRvCmVuYWJsZSB0aGVtIHVuY29uZGl0aW9uYWxseSBvbiBl
dmVyeSBSSzM1ODggYm9hcmQsIGV2ZW4gd2hlbiBhbiBleHRlcm5hbApyZWZlcmVuY2UgY2xvY2sg
aXMgdXNlZD8KCnJvY2tjaGlwX3AzcGh5X3Byb2JlKCkgc3RpbGwgYWNxdWlyZXMgZXZlcnkgY2xv
Y2sgaW4gRFQgdmlhCmRldm1fY2xrX2J1bGtfZ2V0X2FsbCgpLCBhbmQgcm9ja2NoaXBfcDNwaHlf
aW5pdCgpIGVuYWJsZXMgYWxsIG9mIHRoZW0gd2l0aApjbGtfYnVsa19wcmVwYXJlX2VuYWJsZSgp
IHJlZ2FyZGxlc3Mgb2YgcG9ydDBfdXNlX2ludGVybmFsX3JlZmNsayBhbmQKcG9ydDFfdXNlX2lu
dGVybmFsX3JlZmNsay4KClRoaXMgY29udHJhZGljdHMgdGhlIGNvbW1pdCBtZXNzYWdlIGFuZCB1
bmdhdGVzIGFsbCBmb3VyIFBQTEwtc291cmNlZApyZWZfYWx0IGNsb2NrcyBmb3IgdGhlIGxpZmV0
aW1lIG9mIHRoZSBQSFkgb24gZXZlcnkgUkszNTg4IGJvYXJkIHRoYXQKZW5hYmxlcyBwY2llMzBw
aHksIGFkZGluZyB1bm5lY2Vzc2FyeSBwb3dlciBkcmF3IGFuZCBhY3RpdmUgZW5hYmxlCnJlZmVy
ZW5jZXMgb24gUFBMTC4KClVwZGF0aW5nIGNvbW1pdCAicGh5OiByb2NrY2hpcDogc25wcy1wY2ll
Mzogc3VwcG9ydCBwZXItcG9ydCBpbnRlcm5hbCByZWZjbGsiCnRvIGFjcXVpcmUgcGNsayBzZXBh
cmF0ZWx5IGFuZCBvbmx5IHJlcXVlc3QgYW5kIGVuYWJsZSBwaHkwX3JlZl9hbHRfcC9tIG9yCnBo
eTFfcmVmX2FsdF9wL20gd2hlbiB0aGUgY29ycmVzcG9uZGluZyBwb3J0IHVzZXMgdGhlIGludGVy
bmFsIHJlZmNsayB3b3VsZAptYXRjaCB0aGUgY29tbWl0IG1lc3NhZ2UgYW5kIGtlZXAgdW51c2Vk
IHJlZl9hbHQgZ2F0ZXMgb2ZmLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2Fz
aGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxMTA4MDMxMS40MDIwMDk2LTEtc2hhd24ubGluQHJv
Y2stY2hpcHMuY29tP3BhcnQ9MwoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtcGh5Cg==
