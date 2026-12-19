Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C68606A32F
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 19:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QZ3Tu/Gm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bG/xoeXr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=632OCoj2jkrp5iycK8CumsGpdDLrgJncEcx2zOgrR8Q=; b=QZ3Tu/GmqrHUHL9SKlwZGQ2fpm
	4aO9feul6C1K8PB0MDbhQ2MNqyVrU8sNpJWV+Zu6qneqGwaJ/3T2TuKAr4jKlDu7mMGnSRoQ7j1Yt
	SvsB/2mCvF/+hC+uHD1DfgzVq9yxZ8HkGsIzwCrigS0bl5RfXJEOOzNW51JblwiBlX40Gfg94Bl4U
	vxV0iDKEYO+9tdnO/eeylCZPd0rPU2lnXAvsWJfWMse2k4P94VWPFWPeFkl5UwXWOZbdDpFXesLr+
	ncm1zqwxS/IXxWyEUJwDhANWRvgnhkpdqU/ZhsZLQ1Oa+JQTiMWBIsKl//uqtCk6Bd4qdAFttEt2m
	F3cvsuJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf04f-00000005HCn-2uyI;
	Sat, 19 Dec 2026 19:26:33 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf04e-00000005HCd-0R5B
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 19:26:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3AD5E60621;
	Sat, 19 Dec 2026 19:26:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83AC41F000D9;
	Sat, 19 Dec 2026 19:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797708390;
	bh=Yt0DY5SHc3pNGHhyA+mgCHfCRX7y7VB2q5ieLBzt9eg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bG/xoeXrZMWx3/9kQpq8vkOXlH+3nVLCa4D5cCv1AJJlG9uYBUbcmzyDK2xEBiuJ+
	 Ntzf0Bx2H9WFu4peir7G/93NIfNytaU0GEwFuvHiT0/stYEPIcB+hJxk3K911ZVD5B
	 fGNKIrYCVdt5RCzsVePe35OQOfWdy5cHEPUE1Pya2oMoOQGXlODdgvhpKVsScUNux/
	 g/rmaqKZyb90HZgT5kufqfNaPoOg/tkxLBuWSE1WdMPS7X5S2fZmfk4r6IBg83+DHm
	 QD/nxP3Ahb6V/FUQnshSglQ1XpBx9F2NwFMsu1u76JRCsl1SdhV4rJbm2NSYyVf55o
	 3Ie/kdUSJgZgw==
Message-ID: <sashiko-outbox-279783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/3] phy: renesas: rcar-gen5-mpphy: Document how to
 obtain firmware
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, wsa+renesas@sang-engineering.com
In-Reply-To: <20261219192003.84129-4-marek.vasut+renesas@mailbox.org>
References: <20261219192003.84129-1-marek.vasut+renesas@mailbox.org>
 <20261219192003.84129-4-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 19:26:30 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiByZW5lc2FzOiByY2Fy
LWdlbjUtbXBwaHkgZG9jIGtlZXBzIDB4IHByZWZpeCBiZWZvcmUgeHhkIC1yCiAgLXAKLS0KCmNv
bW1pdCBiMzAyYzM2YzQ4MTk2NmMzMTUzNGNhNzg5MzBhMjVjODMyNjE2NTQ1CkF1dGhvcjogTWFy
ZWsgVmFzdXQgPG1hcmVrLnZhc3V0K3JlbmVzYXNAbWFpbGJveC5vcmc+CgpwaHk6IHJlbmVzYXM6
IHJjYXItZ2VuNS1tcHBoeTogRG9jdW1lbnQgaG93IHRvIG9idGFpbiBmaXJtd2FyZQoKVGhpcyBj
b21taXQgYWRkcyBkb2N1bWVudGF0aW9uIGRlc2NyaWJpbmcgaG93IHRvIGNvbnZlcnQgdGhlIFJl
bmVzYXMgUi1DYXIKWDVIIE11bHRpLVByb3RvY29sIFBIWSBmaXJtd2FyZSBmcm9tIHRoZSBkYXRh
c2hlZXQgc3ByZWFkc2hlZXQgaW50byB0aGUKYmluYXJ5IGZpbGUgZXhwZWN0ZWQgYnkgdGhlIGRy
aXZlci4KCj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZHJpdmVyLWFwaS9waHkvcmVuZXNh
cy1yY2FyLWdlbjUtbXBwaHktZmlybXdhcmUucnN0IGIvRG9jdW1lbnRhdGlvbi9kcml2ZXItYXBp
L3BoeS9yZW5lc2FzLXJjYXItZ2VuNS1tcHBoeS1maXJtd2FyZS5yc3QKPiBuZXcgZmlsZSBtb2Rl
IDEwMDY0NAo+IGluZGV4IDAwMDAwMDAwMDAwMDAuLmNlMmZiYTAzZGUwZGEKPiAtLS0gL2Rldi9u
dWxsCj4gKysrIGIvRG9jdW1lbnRhdGlvbi9kcml2ZXItYXBpL3BoeS9yZW5lc2FzLXJjYXItZ2Vu
NS1tcHBoeS1maXJtd2FyZS5yc3QKClsgLi4uIF0KCj4gKy4uIGNvZGUtYmxvY2s6OiBzaAo+ICsK
PiArCSQgbGlicmVvZmZpY2UgLS1oZWFkbGVzcyAtLWNvbnZlcnQtdG8gY3N2IE1QUEhZX2Z3X29m
ZnNldGFkZHJfZGF0YV92ZXI0cDAxYV9wYXRjaDBhLnhsc3gKPiArCSQgdGFpbCAtbiArMyBNUFBI
WV9md19vZmZzZXRhZGRyX2RhdGFfdmVyNHAwMWFfcGF0Y2gwYS5jc3YgfCBjdXQgLWQgIiwiIC1m
IDMgfCBcCj4gKwkJc2VkICdzQDB4XCguLlwpXCguLlwpQDB4XDJcMUAnIHwgeHhkIC1yIC1wID4g
cmNhcl9nZW41X21wX3BoeS5iaW4KCltTZXZlcml0eTogTG93XQpTaG91bGQgdGhlIHNlZCByZXBs
YWNlbWVudCBzdHJpcCB0aGUgMHggcHJlZml4ICh1c2luZyBAXDJcMUAgaW5zdGVhZCBvZgpAMHhc
MlwxQCkgYmVmb3JlIHBpcGluZyBpbnRvIHh4ZCAtciAtcD8KClBsYWluIHJldmVyc2UgaGV4ZHVt
cCBtb2RlIGV4cGVjdHMgcmF3IGhleCBkaWdpdHMsIGFuZCBrZWVwaW5nIDB4IG9ubHkgd29ya3MK
b24gVmltIHh4ZCBiZWNhdXNlIGl0IGRpc2NhcmRzIGEgcGVuZGluZyBuaWJibGUgb24gdGhlIG5v
bi1oZXggJ3gnLiAgT3RoZXIKaW1wbGVtZW50YXRpb25zIHN1Y2ggYXMgVG95Ym94IHh4ZCBrZWVw
IHRoZSBsZWFkaW5nIDAgYXMgYSBuaWJibGUgYW5kIHNraXAKJ3gnLCBjb3JydXB0aW5nIHRoZSBi
aW5hcnkgb3V0cHV0IGFuZCBmYWlsaW5nIHRoZSBzaGEyNTZzdW0gY2hlY2suCgotLSAKU2FzaGlr
byBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjE5MTky
MDAzLjg0MTI5LTEtbWFyZWsudmFzdXQrcmVuZXNhc0BtYWlsYm94Lm9yZz9wYXJ0PTMKCi0tIAps
aW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBz
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
