Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289CA606A339
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nWPyb2cB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAKQDbUk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mNWDBXImCPSFDKpg/SuPuWE7PKnx547i7puDrmkKV40=; b=nWPyb2cBbSUruOpvmt9jGLboUt
	gkzOftPvqjIqJFXdXdvAIwaFpZ3kQxyoe3IKhlWIrrTsHDOY7K5LxuOg8L8CEXBfb5mLCkbDviMYl
	LkPrnFRgmQPnOiguHxZ498VzONQZtAowIOMcmNXlvP4IRLdsTYA/9jQ8mlznSTAezFr2KcgyHdLfV
	YKhSuGNs4uPqu6RsVW2CTpniWEPy5Fz/0A5yYxNiRHEpQViAXDSWNAQVo7E4d3ZDTL7WQhMy9S87F
	NVcapeqdMbtXN40GfIJikqubksEvYlstRQqEVpYmUdB5n9b9wgXopp0Jk0qUpIyxfluln5PZ5ln88
	kDY7MjPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhan-0000000BACM-3ABB;
	Wed, 02 Dec 2026 10:29:41 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYham-0000000BAC6-3l5i
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:29:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 688CB436A0;
	Wed,  2 Dec 2026 10:29:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C6F01F00896;
	Wed,  2 Dec 2026 10:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796207379;
	bh=Dkt/OvweUwm5uCjS9OIDzmVAzwDkltWAYFeTa/PNWkQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bAKQDbUk8U0wRzp9+TpGnva51IzjEeoXtjzUB+dc7JXQLHVsFw0BgRqTcWMCcGvPL
	 PN+XRTKUeifDxGTJrIMvZQVMYAC9q1jaVSwq8Ew4hZlqlGM3Jmp2nWlcqgiobalgU9
	 AztmhSTZba8XAMKNigz9BgpN18las1aOyqGUbnM5YHJWHp6uicRz91Ic9B23HrkUzc
	 BOsK5CoVMx4MW8e3+VGuH1ua0BrOQ8uEtzfcozYMJj4+dAkdMFDT2l/t7ZBo+q17dw
	 s1og2EmGGJ96VHrJzsWr8ilgCaUdN+3uj/ORqXbS1DPYmY8wo1HYn/4eD2XxabvxL4
	 ArANU6tp2Kalg==
Message-ID: <sashiko-outbox-245465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 08/23] media: qcom: camss: csid: Scale the clocks
 with the CSI-2 link rate
To: "Wenmeng Liu" <wenmeng.liu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-8-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-8-a07210023c55@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 10:29:38 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIG1lZGlhOiBxY29tOiBjYW1z
czogY3NpZDogc2libGluZyBwaHlfcnggYnJhbmNoIGNsb2NrcyBkcm9wCiAgc2hhcmVkIFJDRyBy
YXRlCi0tCgpjb21taXQgY2ZlNWY5MjNhODBmNjIxNzE4MzczMjU5ZTU0ODFlNmU0Zjc1Y2IzOApB
dXRob3I6IExvaWMgUG91bGFpbiA8bG9pYy5wb3VsYWluQG9zcy5xdWFsY29tbS5jb20+CgptZWRp
YTogcWNvbTogY2Ftc3M6IGNzaWQ6IFNjYWxlIHRoZSBjbG9ja3Mgd2l0aCB0aGUgQ1NJLTIgbGlu
ayByYXRlCgpUaGlzIGNvbW1pdCBjYWxjdWxhdGVzIHRoZSBtaW5pbXVtIENTSUQgY29yZSBhbmQg
Q1NJUEhZIHJlY2VpdmUgY2xvY2sKcmF0ZXMgZnJvbSB0aGUgQ1NJLTIgbGluayBmcmVxdWVuY3kg
YWNyb3NzIGFsbCBDU0lEIGdlbmVyYXRpb25zIGFuZCB2b3Rlcwpmb3IgdGhlbSB3aXRoIGNsa19z
ZXRfcmF0ZV9yYW5nZSgpLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS9x
Y29tL2NhbXNzL2NhbXNzLWNzaWQuYyBiL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vcWNvbS9jYW1z
cy9jYW1zcy1jc2lkLmMKPiBpbmRleCBlOGVjYWMzNTA1Yjc3Li4xNWJkZTk1YmVhMDc4IDEwMDY0
NAo+IC0tLSBhL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vcWNvbS9jYW1zcy9jYW1zcy1jc2lkLmMK
PiArKysgYi9kcml2ZXJzL21lZGlhL3BsYXRmb3JtL3Fjb20vY2Ftc3MvY2Ftc3MtY3NpZC5jClsg
Li4uIF0KPiBAQCAtNTMyLDcyICs1MzMsMTk3IEBAIGNvbnN0IHN0cnVjdCBjc2lkX2Zvcm1hdF9p
bmZvICpjc2lkX2dldF9mbXRfZW50cnkoY29uc3Qgc3RydWN0IGNzaWRfZm9ybWF0X2luZm8KWyAu
Li4gXQo+ICsJCS8qCj4gKwkJICogVm90ZSBmb3IgdGhlIHJhdGUgYXMgYSBtaW5pbXVtLCBhcyB0
aGUgY2xvY2sgbWF5IGJlIHNoYXJlZAo+ICsJCSAqIHdpdGggYW5vdGhlciBDU0lEIHdoaWNoIG5l
ZWRzIGl0IHRvIHJ1biBmYXN0ZXIuCj4gKwkJICovCj4gKwkJcmV0ID0gY2xrX3NldF9yYXRlX3Jh
bmdlKGNsb2NrLT5jbGssIGNsb2NrLT5mcmVxW2pdLCBVTE9OR19NQVgpOwo+ICsJCWlmIChyZXQg
PCAwKSB7Cj4gKwkJCWRldl9lcnIoZGV2LCAiY2xrIHNldCByYXRlIHJhbmdlIGZhaWxlZDogJWRc
biIsIHJldCk7Cj4gKwkJCXJldHVybiByZXQ7Cj4gKwkJfQo+ICAJfQo+ICAKPiAgCXJldHVybiAw
Owo+ICB9Cj4gIAo+ICsvKgo+ICsgKiBEcm9wIHRoZSBtaW5pbXVtIHJhdGVzIHRoZSBDU0lEIHZv
dGVzIGZvciBhbmQgdGFrZSBpdHMgY2xvY2tzIGJhY2sgdG8gdGhlaXIKPiArICogbG93ZXN0IGxl
dmVsLCBvciB0byB0aGUgbG93ZXN0IGxldmVsIHRoZSBvdGhlciB1c2VycyBvZiBhIHNoYXJlZCBj
bG9jayBuZWVkLgo+ICsgKi8KPiArc3RhdGljIHZvaWQgY3NpZF9yZWxlYXNlX2Nsb2NrX3JhdGVz
KHN0cnVjdCBjc2lkX2RldmljZSAqY3NpZCkKPiArewo+ICsJaW50IGk7Cj4gKwo+ICsJZm9yIChp
ID0gMDsgaSA8IGNzaWQtPm5jbG9ja3M7IGkrKykgewo+ICsJCXN0cnVjdCBjYW1zc19jbG9jayAq
Y2xvY2sgPSAmY3NpZC0+Y2xvY2tbaV07Cj4gKwkJbG9uZyByYXRlOwo+ICsKPiArCQlpZiAoIWNs
b2NrLT5uZnJlcXMgfHwgIWNzaWRfbWF0Y2hfc2NhbGVkX2Nsb2NrX25hbWUoY2xvY2spKQo+ICsJ
CQljb250aW51ZTsKPiArCj4gKwkJY2xrX2Ryb3BfcmFuZ2UoY2xvY2stPmNsayk7Cj4gKwo+ICsJ
CS8qIFJvdW5kIGZpcnN0LCBzbyB0aGF0IHRoZSByYXRlIHJlc3BlY3RzIHRoZSBvdGhlciB2b3Rl
cyAqLwo+ICsJCXJhdGUgPSBjbGtfcm91bmRfcmF0ZShjbG9jay0+Y2xrLCBjbG9jay0+ZnJlcVsw
XSk7Cj4gKwkJaWYgKHJhdGUgPiAwKQo+ICsJCQljbGtfc2V0X3JhdGUoY2xvY2stPmNsaywgcmF0
ZSk7Cj4gKwl9Cj4gK30KCltTZXZlcml0eTogSGlnaF0KQ2FuIHZvdGluZyBvbiBhIGNoaWxkIHBo
eV9yeCBicmFuY2ggY2xvY2sgYWxsb3cgYSBzaWJsaW5nIGJyYW5jaCBjbG9jayB0bwpkcm9wIHRo
ZSBzaGFyZWQgcGFyZW50IFJDRyBiZWxvdyBhbiBhY3RpdmUgQ1NJRCdzIG1pbmltdW0gcmF0ZT8K
Ck9uIFNvQ3Mgc3VjaCBhcyBTTTg1NTAsIFNNODc1MCwgRWxpemEgYW5kIEthYW5hcGFsaSwgZnVs
bCBDU0lEcyB1c2UKY3NpcGh5X3J4IChDQU1fQ0NfQ1NJRF9DU0lQSFlfUlhfQ0xLKSB3aGlsZSBs
aXRlIENTSURzIHVzZQp2ZmVfbGl0ZV9jcGh5X3J4IChDQU1fQ0NfSUZFX0xJVEVfQ1BIWV9SWF9D
TEspLCBhbmQgb24gU002MTUwIGVhY2ggQ1NJRAp1c2VzIGl0cyBvd24gdmZlMF9jcGh5X3J4LCB2
ZmUxX2NwaHlfcnggb3IgdmZlX2xpdGVfY3BoeV9yeCBjbG9jazoKCmRyaXZlcnMvbWVkaWEvcGxh
dGZvcm0vcWNvbS9jYW1zcy9jYW1zcy5jOgogICAgLyogQ1NJRCAwICovCiAgICB7CiAgICAgICAg
Li4uCiAgICAgICAgLmNsb2NrID0geyAiY3NpZCIsICJjc2lwaHlfcngiIH0sCiAgICAgICAgLmNs
b2NrX3JhdGUgPSB7IHsgNDAwMDAwMDAwLCA0ODAwMDAwMDAgfSwKICAgICAgICAgICAgICAgICAg
ICAgICAgeyA0MDAwMDAwMDAsIDQ4MDAwMDAwMCB9IH0sCiAgICAuLi4KICAgIC8qIENTSUQgMyAo
bGl0ZSkgKi8KICAgIHsKICAgICAgICAuLi4KICAgICAgICAuY2xvY2sgPSB7ICJ2ZmVfbGl0ZV9j
c2lkIiwgInZmZV9saXRlX2NwaHlfcngiIH0sCiAgICAgICAgLmNsb2NrX3JhdGUgPSB7IHsgNDAw
MDAwMDAwLCA0ODAwMDAwMDAgfSwKICAgICAgICAgICAgICAgICAgICAgICAgeyA0MDAwMDAwMDAs
IDQ4MDAwMDAwMCB9IH0sCgpJbiB0aGUgY2FtY2MgY2xvY2sgZHJpdmVycywgdGhlc2UgYXJlIGRp
c3RpbmN0IGNsa19icmFuY2gyIGxlYWYgY2xvY2tzCndpdGggQ0xLX1NFVF9SQVRFX1BBUkVOVCBw
YXJlbnRlZCB0byBhIHNpbmdsZSBzaGFyZWQgUkNHCihjYW1fY2NfY3BoeV9yeF9jbGtfc3JjKS4K
CmNsa19zZXRfcmF0ZV9yYW5nZSgpIHJlY29yZHMgdGhlIG1pbmltdW0gcmF0ZSBjb25zdHJhaW50
IG9uIHRoZSBjaGlsZApicmFuY2ggY2xvY2sncyBjbGtfY29yZSwgbm90IG9uIHRoZSBwYXJlbnQg
UkNHLiAgV2hlbiBhbm90aGVyIENTSUQgdXNpbmcKYSBzaWJsaW5nIGJyYW5jaCBjbG9jayBzdGFy
dHMgYSBzbG93ZXIgc3RyZWFtIGluIGNzaWRfc2V0X2Nsb2NrX3JhdGVzKCkKb3Igc3RvcHMgc3Ry
ZWFtaW5nIGluIGNzaWRfcmVsZWFzZV9jbG9ja19yYXRlcygpIGFuZCBsb3dlcnMgaXRzIGJyYW5j
aApjbG9jayB0byBjbG9jay0+ZnJlcVswXSwgdGhlIENDRiByYXRlIGNhbGN1bGF0aW9uIG9ubHkg
Y2hlY2tzIHRoZSBib3VuZHMKb24gdGhhdCBzaWJsaW5nIGJyYW5jaCBjbGtfY29yZSBhbmQgdGhl
IHBhcmVudCBSQ0cgY2xrX2NvcmUuICBCZWNhdXNlCm5laXRoZXIgaG9sZHMgdGhlIGFjdGl2ZSBD
U0lEJ3MgbWluaW11bSB2b3RlLCBjbGtfY2hhbmdlX3JhdGUoKQpyZXByb2dyYW1zIGNhbV9jY19j
cGh5X3J4X2Nsa19zcmMgdG8gdGhlIGxvd2VyIGZyZXF1ZW5jeSBhbmQgdW5kZXJjbG9ja3MKdGhl
IGFjdGl2ZSBDU0lEJ3MgcmVjZWl2ZSBpbnRlcmZhY2UgbWlkLXN0cmVhbS4KCi0tIApTYXNoaWtv
IEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDItYWRk
LXN1cHBvcnQtZm9yLWNhbXNzLW9uLXNtODc1MC12OC0wLWEwNzIxMDAyM2M1NUBvc3MucXVhbGNv
bW0uY29tP3BhcnQ9OAoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtcGh5Cg==
