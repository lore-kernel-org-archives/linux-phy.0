Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00FA606A685
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 09:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tvVLfT9/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGGSLakw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oZ799ZkR375Sq/fELfbhv4efEmd6ep7ZzrciaW4Ypz4=; b=tvVLfT9/dF9BhAKucCfTR6k9pG
	CLQ2vc56pu6xDCjqtAxqSfEYbVjvcHbTX7N/VSoN8INACnx03E2uzMu5djTuidKhsu9riXkt6n3Mg
	Xp5Ray92gqa9gQmrvrRONCtzzvBBRbkL6wpUFL7FRaKYch3Rp8gZpo0t7DPkg1NuSuatuMcpG4xRw
	nbki1nZz6MSlpnO2JEW8d+ngPZdGelctE/Db/Xc+s2AjY34tvk2O4og/sjNOHU73Q3LX1ixatqTuG
	dmgP2h6FKt1ArrlQ4ITio2oY/wAe80xfEVZWDTB3UmCgfWaTs2FLGZR4yiKihattFMEkk8+npRtTj
	s1laaB5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCpO-00000007A6L-2Kri;
	Thu, 31 Dec 2026 09:52:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCpN-00000007A6B-0mzR
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 09:52:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A5B23600E7;
	Thu, 31 Dec 2026 09:52:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17CA1F000DB;
	Thu, 31 Dec 2026 09:52:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710728;
	bh=NurqgyUkcajlLQCwulZ9I9BWNVvwPEt/TdB2rDGi5GA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QGGSLakwPiahN1vfRDURmmOmR5qbS2pTPxVqf+ESrw19P0mr9P4BpVXM7AVQC+wvU
	 qx3V5ct0Or57Nfot5y//ABmzNE6mCCSah3nFpr/F9yok3bPhq9YQGhODPLnLDMhEF1
	 ztfVGqC4A8vSAZWGdbJ0C8aFaGXw6NwzlSAqUhiTmgjtWXWH/ZBIG7p6Q1Nl99Ok4M
	 ESkZRR1ROPd8xNcP6jPg0aRE3AzR05/dFGEUx6KrXwo6eehxlc+m4Vsad8QCsrQC1M
	 fQbR5RONU5FO9DWmlTaERNyF8PvTh0QtsDwZu5at4qckzaKEr2sTCxjQTC6qQdLksd
	 o/pHwz7ETnVHA==
Message-ID: <sashiko-outbox-293816@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 02/13] phy: qualcomm: qcom-uniphy-pcie-28lp: Convert
 to PCIe/USB3 combo PHY driver
To: "George Moussalem" <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-ipq5018-usb3-v5-2-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
 <20261231-ipq5018-usb3-v5-2-487dc1ef1241@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 09:52:07 +0000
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHBoeTogcWNvbTogS2Nv
bmZpZyBkcm9wcyBDT01NT05fQ0xLIGFuZCBIQVNfSU9NRU0KICBkZXBlbmRlbmNpZXMKLSBbTG93
XSBwaHk6IHFjb206IHJlbmFtaW5nIEtjb25maWcgc3ltYm9sIGJyZWFrcyBleGlzdGluZyAuY29u
ZmlnIGZpbGVzCi0tCgpjb21taXQgYTc3NzEwM2ZjNzk0ZDEyYWM4YzMzMGFlMWVjN2NkY2QzMGQ5
YzIyYgpBdXRob3I6IEdlb3JnZSBNb3Vzc2FsZW0gPGdlb3JnZS5tb3Vzc2FsZW1Ab3V0bG9vay5j
b20+CgpwaHk6IHF1YWxjb21tOiBxY29tLXVuaXBoeS1wY2llLTI4bHA6IENvbnZlcnQgdG8gUENJ
ZS9VU0IzIGNvbWJvIFBIWSBkcml2ZXIKClRoaXMgY29tbWl0IHJlbmFtZXMgdGhlIFF1YWxjb21t
IElQUTUzMzIvSVBRNTAxOCAyOGxwIFBDSWUgVU5JUEhZIGRyaXZlcgphbmQgaXRzIGludGVybmFs
IHN5bWJvbHMgdG8gcHJlcGFyZSBmb3IgYWRkaW5nIFVTQjMgc3VwcG9ydCwgYW5kIGRyb3BzIHRo
ZQp1bm5lY2Vzc2FyeSBpbmxpbmUgcXVhbGlmaWVyIGZyb20gcWNvbV91bmlwaHlfcGNpZV91c2Iz
X2dldF9yZXNvdXJjZXMoKS4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L3F1YWxjb21tL0tj
b25maWcgYi9kcml2ZXJzL3BoeS9xdWFsY29tbS9LY29uZmlnCj4gaW5kZXggNzg4NWU5OGM5MDRl
OS4uYWRhZmRmOGIwODcwZiAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9xdWFsY29tbS9LY29u
ZmlnCj4gKysrIGIvZHJpdmVycy9waHkvcXVhbGNvbW0vS2NvbmZpZwo+IEBAIC0xNzMsMTkgKzE3
Myw2IEBAIGNvbmZpZyBQSFlfUUNPTV9NMzFfVVNCCj4gIAkgIG1hbmFnZW1lbnQuIFRoaXMgZHJp
dmVyIGlzIHJlcXVpcmVkIGV2ZW4gZm9yIHBlcmlwaGVyYWwgb25seSBvcgo+ICAJICBob3N0IG9u
bHkgbW9kZSBjb25maWd1cmF0aW9ucy4KPiAgCj4gLWNvbmZpZyBQSFlfUUNPTV9VTklQSFlfUENJ
RV8yOExQCj4gLQlib29sICJQQ0lFIFVOSVBIWSAyOExQIFBIWSBkcml2ZXIiCj4gLQlkZXBlbmRz
IG9uIEFSQ0hfUUNPTSB8fCBDT01QSUxFX1RFU1QKPiAtCWRlcGVuZHMgb24gQ09NTU9OX0NMSwo+
IC0JZGVwZW5kcyBvbiBIQVNfSU9NRU0KPiAtCWRlcGVuZHMgb24gT0YKPiAtCXNlbGVjdCBHRU5F
UklDX1BIWQo+IC0JaGVscAo+IC0JICBFbmFibGUgdGhpcyB0byBzdXBwb3J0IHRoZSBQQ0llIFVO
SVBIWSAyOExQIHBoeSB0cmFuc2NlaXZlciB0aGF0Cj4gLQkgIGlzIHVzZWQgd2l0aCBQQ0llIGNv
bnRyb2xsZXJzIG9uIFF1YWxjb21tIElQUTUzMzIgY2hpcHMuIEl0Cj4gLQkgIGhhbmRsZXMgUEhZ
IGluaXRpYWxpemF0aW9uLCBjbG9jayBtYW5hZ2VtZW50IHJlcXVpcmVkIGFmdGVyCj4gLQkgIHJl
c2V0dGluZyB0aGUgaGFyZHdhcmUgYW5kIHBvd2VyIG1hbmFnZW1lbnQuCj4gLQo+ICBjb25maWcg
UEhZX1FDT01fTTMxX0VVU0IKPiAgCXRyaXN0YXRlICJRdWFsY29tbSBNMzEgZVVTQjIgUEhZIGRy
aXZlciBzdXBwb3J0Igo+ICAJZGVwZW5kcyBvbiBVU0IgJiYgKEFSQ0hfUUNPTSB8fCBDT01QSUxF
X1RFU1QpCj4gQEAgLTE5Niw2ICsxODMsMTcgQEAgY29uZmlnIFBIWV9RQ09NX00zMV9FVVNCCj4g
IAkgIHVwIG9mIHRoZSBhc3NvY2lhdGVkIFVTQiByZXBlYXRlciB0aGF0IGlzIHBhaXJlZCB3aXRo
IHRoZSBlVVNCMgo+ICAJICBQSFkuCj4gIAo+ICtjb25maWcgUEhZX1FDT01fVU5JUEhZX1BDSUVf
VVNCM18yOExQCgpbU2V2ZXJpdHk6IExvd10KV29uJ3QgcmVuYW1pbmcgUEhZX1FDT01fVU5JUEhZ
X1BDSUVfMjhMUCB0byBQSFlfUUNPTV9VTklQSFlfUENJRV9VU0IzXzI4TFAKc2lsZW50bHkgZHJv
cCB0aGUgZHJpdmVyIGZyb20gZXhpc3RpbmcgLmNvbmZpZyBmaWxlcz8gIFVwZ3JhZGluZyBhbgpJ
UFE1MDE4IG9yIElQUTUzMzIgY29uZmlnIHZpYSBtYWtlIG9sZGRlZmNvbmZpZyB3aWxsIGRpc2Fi
bGUgUENJZSBQSFkKc3VwcG9ydCB1bmxlc3MgdGhlIG9yaWdpbmFsIHN5bWJvbCBuYW1lIGlzIGtl
cHQuCgo+ICsJYm9vbCAiUXVhbGNvbW0gSVBRNTMzMiBVTklQSFkgUENJZSBVU0IzIDI4TFAgUEhZ
IGRyaXZlciIKPiArCWRlcGVuZHMgb24gT0YgJiYgKEFSQ0hfUUNPTSB8fCBDT01QSUxFX1RFU1Qp
Cj4gKwlzZWxlY3QgR0VORVJJQ19QSFkKPiArCXNlbGVjdCBNRkRfU1lTQ09OCgpbU2V2ZXJpdHk6
IE1lZGl1bV0KRG9lcyBkcm9wcGluZyB0aGUgQ09NTU9OX0NMSyBhbmQgSEFTX0lPTUVNIGRlcGVu
ZGVuY2llcyBjYXVzZSBidWlsZCBhbmQKbGluayByZWdyZXNzaW9ucyB1bmRlciBDT01QSUxFX1RF
U1Q/CgpXaXRoIENPTkZJR19PRj15LCBDT05GSUdfQ09NUElMRV9URVNUPXkgYW5kIENPTkZJR19D
T01NT05fQ0xLPW4sCnBoeV9waXBlX2Nsa19yZWdpc3RlcigpIGZhaWxzIHRvIGxpbmsgYWdhaW5z
dCBfX2Nsa19od19yZWdpc3Rlcl9maXhlZF9yYXRlCmFuZCBkZXZtX29mX2Nsa19hZGRfaHdfcHJv
dmlkZXIsIHJlZ3Jlc3NpbmcgY29tbWl0IGJlOGYyM2NlYmRiOSAoInBoeToKcWNvbTogdW5pcGh5
LTI4bHA6IGFkZCBDT01NT05fQ0xLIGRlcGVuZGVuY3kiKS4KCldpdGhvdXQgSEFTX0lPTUVNLCBz
ZWxlY3RpbmcgTUZEX1NZU0NPTiB0cmlnZ2VycyBhbiB1bm1ldCBLY29uZmlnIGRpcmVjdApkZXBl
bmRlbmN5IHdhcm5pbmcgKHNpbmNlIE1GRF9TWVNDT04gaXMgaW5zaWRlIGlmIEhBU19JT01FTSks
IGFuZApxY29tX3VuaXBoeV9wY2llX3VzYjNfZ2V0X3Jlc291cmNlcygpIGNhbGxzCmRldm1fcGxh
dGZvcm1fZ2V0X2FuZF9pb3JlbWFwX3Jlc291cmNlKCksIHdoaWNoIHJlcXVpcmVzIENPTkZJR19I
QVNfSU9NRU0uCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8j
L3BhdGNoc2V0LzIwMjYxMjMxLWlwcTUwMTgtdXNiMy12NS0wLTQ4N2RjMWVmMTI0MUBvdXRsb29r
LmNvbT9wYXJ0PTIKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5p
bmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LXBoeQo=
