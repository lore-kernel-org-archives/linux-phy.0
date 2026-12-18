Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31E6606A32D
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 07:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2kq5m+1W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNQxJ0cx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jG26x6tX7waiKfdj6gZM6oB1yUWliQkaUZDZn+dyInU=; b=2kq5m+1WECiT13mhsT7FylHTID
	2bf41yHB6Mv3o+V0jgZ02OCChEQYD7xmCHPaQqVgrsO0WGVwxsjTY4JqK1UZAEf65lnGktMFRJfEe
	d5wmc/faAVGfpW5bcGCVbWPPtgfQx2rpYaocgmjLXKJot+/20aw+LU8o0DbUXPeDmfpLtvT+5OO7q
	Mirf+Y6/gNC1Is34KWxyFEu07/3HjdaGklNENeseEcuGcAYEpyebzmUs7JzfE3BFnQ18doyP2XIan
	zkhmv9yt/BOe97vAQCUOi9J0ku4Nc7Yss1DvDcUmw3nhy73XG17YbcHd9Amo9RCZYodCRXUiJZomd
	wW55pXQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSsR-00000001WXw-2Dlm;
	Fri, 18 Dec 2026 07:59:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSsP-00000001WXZ-2Jx4
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 07:59:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 746D661B65;
	Fri, 18 Dec 2026 07:59:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D18141F000D9;
	Fri, 18 Dec 2026 07:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797580780;
	bh=3lU1Lui6LHTPvq27/oMxfB4OXno9jDQ2ACyuQMFNcSU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hNQxJ0cx3BIy9W4y4aMYt02M0gqkUiXR9/ChdJ1LURSQEOLGBVRY9jhOEymqqgRnV
	 ZkwXA1JenIpxFHyY5YdMl0+psbcZOeMEAHBWOMzYKQzvsd4vIMlBR/OcqhqWhd544V
	 cROM5OIaYhD0cUiuHyKpdngL5us6Na6IH7hICh88V1MOL1r6T4I8W/u5HxsatJrGRp
	 V0RgjFfXTEjcsF43RKObhqkY2euFM1m8mmbKxExFr7AqY0Yy1P9Ippfvhe+4+GLpW0
	 fhfIYhkGop14A5WzPUcZqkrSe5sY+xCaJh5DBULEkg9oDimIQYsbNhP56oQO505rrK
	 MX4Ama4+X5VcA==
Message-ID: <sashiko-outbox-276960@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
To: "Jichao Zhu" <jichao.zhu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-qcom-sgmii-scmi-sa8797p-v1-3-c16e2ca405b7@oss.qualcomm.com>
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
 <20261218-qcom-sgmii-scmi-sa8797p-v1-3-c16e2ca405b7@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 07:59:39 +0000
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBxY29tOiBzZ21p
aS1ldGgtc2NtaTogc3RhbGUgZ2VucGQgdm90ZSBsZWZ0IG9uCiAgcG93ZXJfb2ZmKCkKLS0KCmNv
bW1pdCBmZTRlZjFhMzg3ODZhODEwOWFmMjEzZjQzYzQ4MDViYzZjNWNiZGRlCkF1dGhvcjogSmlj
aGFvIFpodSA8amljaGFvLnpodUBvc3MucXVhbGNvbW0uY29tPgoKcGh5OiBxY29tOiBzZ21paS1l
dGgtc2NtaTogYWRkIFNBODc5N1Agc3VwcG9ydAoKVGhpcyBjb21taXQgYWRkcyBTQTg3OTdQIHN1
cHBvcnQgdG8gdGhlIFF1YWxjb21tIFNDTUkgU0dNSUkgUEhZIGRyaXZlcgp3aXRoIHR3byBwZXJm
b3JtYW5jZSBkb21haW5zICgic2VyZGVzIiBhbmQgInNlcmRlcy01ZyIpIGFuZCBhIHNldF9zcGVl
ZCgpCm9wIGZvciBzY2FsaW5nIFVTWEdNSUkgYmFuZHdpZHRoIHZvdGVzLgoKPiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tc2dtaWktZXRoLXNjbWkuYyBiL2RyaXZl
cnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXNnbWlpLWV0aC1zY21pLmMKPiBpbmRleCA4ZDkyMThk
OTU2OGRlLi5lNGUxNmY3NDBjNzY3IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5L3F1YWxjb21t
L3BoeS1xY29tLXNnbWlpLWV0aC1zY21pLmMKPiArKysgYi9kcml2ZXJzL3BoeS9xdWFsY29tbS9w
aHktcWNvbS1zZ21paS1ldGgtc2NtaS5jCgpbIC4uLiBdCgo+IEBAIC0xNjAsMTUgKzE4Myw2MSBA
QCBzdGF0aWMgaW50IHFjb21fZHdtYWNfc2dtaWlfcGh5X3NjbWlfc2V0X21vZGUoc3RydWN0IHBo
eSAqcGh5LCBlbnVtIHBoeV9tb2RlIG1vZAo+ICAJaWYgKCFtKQo+ICAJCXJldHVybiAtRUlOVkFM
Owo+ICAKPiArCS8qCj4gKwkgKiBUaGUgU2VyRGVzIGlzIGNvbm5lY3RlZCB0byBhIGZpeGVkLWxp
bmsgc3dpdGNoIHBvcnQgb3IgdG8gYSBQSFkKPiArCSAqIHVzaW5nIGEgc2luZ2xlIGhvc3QgaW50
ZXJmYWNlLCBzbyB0aGUgbW9kZSBuZXZlciBoYXMgdG8gbW92ZSB0bwo+ICsJICogdGhlIG90aGVy
IGRvbWFpbiB3aGlsZSBwb3dlcmVkIG9uLiBDaGFuZ2luZyB0aGUgbW9kZSB3aXRoaW4gdGhlCj4g
KwkgKiBzYW1lIGRvbWFpbiBpcyBzdGlsbCBhbGxvd2VkLgo+ICsJICovCj4gKwlpZiAobS0+cGRf
aWR4ICE9IHByaXYtPmFjdGl2ZV9wZF9pZHggJiYgcGh5LT5wb3dlcl9jb3VudCkgewo+ICsJCWRl
dl9lcnIoZGV2LCAiY2Fubm90IGNoYW5nZSBwZXJmb3JtYW5jZSBkb21haW4gd2hpbGUgcG93ZXJl
ZCBvblxuIik7Cj4gKwkJcmV0dXJuIC1FQlVTWTsKPiArCX0KPiArCj4gIAlwcml2LT5hY3RpdmVf
cGRfaWR4ID0gbS0+cGRfaWR4OwoKW1NldmVyaXR5OiBNZWRpdW1dCkNhbiBzd2l0Y2hpbmcgcHJp
di0+YWN0aXZlX3BkX2lkeCB3aGlsZSBwb3dlcmVkIG9mZiBsZWF2ZSBhIHN0YWxlIGdlbnBkCnBl
cmZvcm1hbmNlIHZvdGUgb24gdGhlIHByZXZpb3VzbHkgYWN0aXZlIGRvbWFpbj8KCnFjb21fZHdt
YWNfc2dtaWlfcGh5X3NjbWlfcG93ZXJfb2ZmKCkgc2V0cyB0aGUgYWN0aXZlIGRvbWFpbiB0bwpR
Q09NX1NHTUlJX1BIWV9TQ01JX01JTl9QRVJGX0xFVkVMIChTUEVFRF8xMCkgYW5kIGNhbGxzCnBt
X3J1bnRpbWVfcHV0X3N5bmMoZGV2KSB3aXRob3V0IGNsZWFyaW5nIHRoZSBnZW5wZCB2b3RlIHRv
IDAsIHNvCmdlbnBkX3J1bnRpbWVfc3VzcGVuZCgpIHNhdmVzIHRoYXQgbm9uLXplcm8gc3RhdGUg
aW4gZ3BkX2RhdGEtPnJwbV9wc3RhdGUuCgpCZWNhdXNlIFNBODc5N1AgYXR0YWNoZXMgYm90aCAi
c2VyZGVzIiBhbmQgInNlcmRlcy01ZyIgd2l0aApETF9GTEFHX1BNX1JVTlRJTUUgbGlua3MsIHRo
ZSBuZXh0IHBvd2VyX29uKCkgcmVzdW1lcyBib3RoIGRvbWFpbnMgYW5kCmdlbnBkX3J1bnRpbWVf
cmVzdW1lKCkgcmVzdG9yZXMgZ3BkX2RhdGEtPnJwbV9wc3RhdGUgdmlhIFNDTUkgbGV2ZWxfc2V0
LgoKQWZ0ZXIgYSBjcm9zcy1kb21haW4gc3dpdGNoLCB0aGlzIHJlLXZvdGVzIFNQRUVEXzEwIChv
ciB0aGUgcHJpb3IgbGV2ZWwgaWYKbG93ZXJpbmcgZmFpbGVkKSBvbiB0aGUgaW5hY3RpdmUgZG9t
YWluIG9uIGV2ZXJ5IGZ1dHVyZSBwb3dlcl9vbigpLCBzaW5jZQpsYXRlciBwb3dlcl9vZmYoKSBj
YWxscyBvbmx5IHRvdWNoIHRoZSBuZXcgcHJpdi0+YWN0aXZlX3BkX2lkeC4gIEV2ZW4Kd2l0aG91
dCBzd2l0Y2hpbmcgZG9tYWlucywgZXZlcnkgcG93ZXJfb24oKSBzZW5kcyBhIHJlZHVuZGFudCBT
UEVFRF8xMCBJUEMuCgpEcm9wcGluZyB0aGUgZ2VucGQgdm90ZSB0byAwIHdpdGggZGV2X3BtX2dl
bnBkX3NldF9wZXJmb3JtYW5jZV9zdGF0ZSgpCmJlZm9yZSBwbV9ydW50aW1lX3B1dF9zeW5jKGRl
dikgaW4gcG93ZXJfb2ZmKCkgd291bGQgbGVhdmUKZ3BkX2RhdGEtPnJwbV9wc3RhdGUgYXQgMCBh
bmQgYXZvaWQgYm90aCBpc3N1ZXMuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9z
YXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjE4LXFjb20tc2dtaWktc2NtaS1zYTg3OTdwLXYx
LTAtYzE2ZTJjYTQwNWI3QG9zcy5xdWFsY29tbS5jb20/cGFydD0zCgotLSAKbGludXgtcGh5IG1h
aWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
