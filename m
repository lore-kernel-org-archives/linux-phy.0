Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D5D606A32F
	for <linux-phy@archiver.kernel.org>; Sun, 20 Dec 2026 15:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=exyG+WMI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOIXF3r/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tym/flzCXrYtVM7dMnnxowWS8SHFxRYzqRmgua20ixI=; b=exyG+WMIdlTJC0LM/YcuMHQx6x
	HGmrWMXggJIQ6WN7FqlKpNQm05vlBkzirvsmxZ3SMa8GunxwdCDVoYjnoRC+or44OGWElrcmesu/K
	zXzNzBwL55883fPAlyfH1Gk1QGCRRKgMEnoGqjNso6p0BdzDqMcxHwIT8cLcGrDzIlREWEKXw7Ldj
	CYR7n2cPXX1EuzDM2dFUJw/EqiY2Ix071XLk6gZ5Hjhx3nC9hUqtplhEzJ+3/SGYB8UwYQ2r+t4Ia
	f4yngw5G5k8wm8f3/yAIo9yP2SMcR75DvQhmpOfp8g6hp6o9v1XPAkeTBPqHM8kxW3OkMsMy+YQ/B
	tkvSX//Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIX4-00000006Q0j-2K6F;
	Sun, 20 Dec 2026 15:09:06 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIX3-00000006Q0c-0xXe
	for linux-phy@lists.infradead.org;
	Sun, 20 Dec 2026 15:09:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A9364611FA;
	Sun, 20 Dec 2026 15:09:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 093521F000D9;
	Sun, 20 Dec 2026 15:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779344;
	bh=vfh4tBHQYGF4qSXYhtSk//kcVF7VfE6snhaFEbjCFxc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hOIXF3r/8mSYbYkEUyBd13J3/mvaGUlztCaCcP//59aDQQ+ca6QZBhpk3XNM0uP2w
	 GeekcGBz4t/hvXI8Tbcuer5j89luAmOx9/feyXBO27EeM4j6l1u9kJDCoLYAjLhmd3
	 3ZpSRDDv5vddDM5mJhlAJQBrmiIoDN8EID7CUCj9Q6wnduIuZUzefbV4+E9uH4ZHeF
	 L/HUx2TlR5V26rP5bhtQjPJHVj8eFhlqNwoM7x6WIYx7LRY7lnOXIxpZI8ldfsDOxI
	 YHDzGflpzRbFY4X3xtIv+y7gb7PVF4wPw9EGHt1/xR6pK2RoCwMNRKlyQ3ZFgX1ucm
	 zJB3K37U95Y1w==
Message-ID: <sashiko-outbox-280481@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] clk: samsung: exynos7: Add the FSYS0 HSIC and
 USB host clocks
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-2-54976033741d@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com>
 <20261220-phy-samsung-usb2-exynos7420-hsic-v2-2-54976033741d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 15:09:03 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBzYW1zdW5nOiBt
aXNzaW5nIHBkaXYgY2hlY2sgYW5kIHJvbGxiYWNrIGluCiAgc2Ftc3VuZ19wbGwzeHh4X2VuYWJs
ZSgpCi0tCgpjb21taXQgYTk2MmI5OTMwMzkyNzY5OGFlOGIzMWVmOWIxY2ExOTU1Y2Y5OTM4MQpB
dXRob3I6IEppYW5nIFRpYW55b3UgPGppYW5ndGlhbnlvdTE4OUBnbWFpbC5jb20+CgpjbGs6IHNh
bXN1bmc6IGV4eW5vczc6IEFkZCB0aGUgRlNZUzAgSFNJQyBhbmQgVVNCIGhvc3QgY2xvY2tzCgpU
aGlzIGNvbW1pdCBhZGRzIHRoZSBIU0lDIFBMTCwgZGl2aWRlciwgYnJpZGdlLCBhbmQgUEhZIGNs
b2NrcyB0byBDTVVfRlNZUzAKb24gRXh5bm9zNyBhbmQgcmV0dXJucyAwIGZyb20gc2Ftc3VuZ19w
bGwzNXh4X3JlY2FsY19yYXRlKCkgd2hlbiBwZGl2IGlzIDAuCgo+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL2Nsay9zYW1zdW5nL2Nsay1wbGwuYyBiL2RyaXZlcnMvY2xrL3NhbXN1bmcvY2xrLXBsbC5j
Cj4gaW5kZXggM2Q4MzdiZDc0MzU1OC4uMDc1YmFkMmI0NWQzZCAxMDA2NDQKPiAtLS0gYS9kcml2
ZXJzL2Nsay9zYW1zdW5nL2Nsay1wbGwuYwo+ICsrKyBiL2RyaXZlcnMvY2xrL3NhbXN1bmcvY2xr
LXBsbC5jCj4gQEAgLTIyMSw2ICsyMjEsMTAgQEAgc3RhdGljIHVuc2lnbmVkIGxvbmcgc2Ftc3Vu
Z19wbGwzNXh4X3JlY2FsY19yYXRlKHN0cnVjdCBjbGtfaHcgKmh3LAo+ICAJcGRpdiA9IChwbGxf
Y29uID4+IFBMTDM1WFhfUERJVl9TSElGVCkgJiBQTEwzNVhYX1BESVZfTUFTSzsKPiAgCXNkaXYg
PSAocGxsX2NvbiA+PiBQTEwzNVhYX1NESVZfU0hJRlQpICYgUExMMzVYWF9TRElWX01BU0s7Cj4g
IAo+ICsJLyogQSBwb3dlcmVkLWRvd24gSFNJQyBQTEwgbWF5IG5vdCBoYXZlIGJlZW4gcHJvZ3Jh
bW1lZCB5ZXQuICovCj4gKwlpZiAoIXBkaXYpCj4gKwkJcmV0dXJuIDA7Cj4gKwo+ICAJZnZjbyAq
PSBtZGl2Owo+ICAJZG9fZGl2KGZ2Y28sIChwZGl2IDw8IHNkaXYpKTsKPiAgCgpbU2V2ZXJpdHk6
IE1lZGl1bV0KV2hhdCBoYXBwZW5zIGlmIGEgY29uc3VtZXIgZW5hYmxlcyBGT1VUX0hTSUNfUExM
IGJlZm9yZSBjbGtfc2V0X3JhdGUoKQpwcm9ncmFtcyB2YWxpZCBkaXZpZGVycz8KCnNhbXN1bmdf
cGxsM3h4eF9lbmFibGUoKSBzZXRzIEJJVChwbGwtPmVuYWJsZV9vZmZzKSB3aXRob3V0IGNoZWNr
aW5nIHBkaXYKYW5kIGxlYXZlcyB0aGF0IGJpdCBzZXQgaWYgc2Ftc3VuZ19wbGxfbG9ja193YWl0
KCkgcmV0dXJucyAtRVRJTUVET1VULgpjbGtfY29yZV9lbmFibGUoKSBkb2VzIG5vdCBjYWxsIG9w
cy0+ZGlzYWJsZSgpIG9yIGluY3JlbWVudCBlbmFibGVfY291bnQKb24gZXJyb3IsIGFuZCBzYW1z
dW5nX3BsbDM1eHhfY2xrX29wcyBoYXMgbm8gLmlzX2VuYWJsZWQgY2FsbGJhY2suCgpUaGF0IGxl
YXZlcyB0aGUgZW5hYmxlIGJpdCBzdHVjayBpbiBoYXJkd2FyZSB3aGlsZSBlbmFibGVfY291bnQg
c3RheXMgMCwKc28gYSBsYXRlciBjbGtfc2V0X3JhdGUoKSBwcmVzZXJ2ZXMgaXQgaW4gc2Ftc3Vu
Z19wbGwzNXh4X3NldF9yYXRlKCkgYW5kCmxvY2tzIHRoZSBQTEwgd2l0aG91dCB0aGUgY2xvY2sg
ZnJhbWV3b3JrIGtub3dpbmcgaXQgaXMgZW5hYmxlZC4gIFNob3VsZApzYW1zdW5nX3BsbDN4eHhf
ZW5hYmxlKCkgcmVqZWN0IHBkaXYgPT0gMCBhbmQgY2xlYXIgdGhlIGJpdCBvbiB0aW1lb3V0PwoK
LS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8y
MDI2MTIyMC1waHktc2Ftc3VuZy11c2IyLWV4eW5vczc0MjAtaHNpYy12Mi0wLTU0OTc2MDMzNzQx
ZEBnbWFpbC5jb20/cGFydD0yCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1waHkK
