Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0407606A31A
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 22:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZZmgrBIX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRnmrTOo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D3v5Wqgqvzffmt5kvzhghtlH91NW93CFtGgB3L2DtqM=; b=ZZmgrBIXbFpliMpfpID5ASTim0
	GVR/xoZolN5p+yywRrl6QzD5lp6E3RIU7sii7mhH6YqYefJiaBu+Fvw6Nq6xf6b3JIgByQZ15ueLw
	iXXEbNvHo54FvntPDkYH7Tyj5NuzFwY7IM4SsZp8eEJnJYkklp27KKzRon4RbAEnWs3Jy2lYIlrEX
	BZ4/nDLf/wuTJI99r41j/Rmof0OuxDiGEnpqYH3RzZ6ohQOmJArV+gFJJfNCy6kcWSwjsQ08SgEkM
	GPOWoNSw5JwxWad3LtI1sbrTgvNI4l4M2plIJ9B0d2c3rLzNQF0TmAtBT5shZGqIsGkt5UUqct1BT
	QK4OdcjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflS5-00000009HPz-1lFq;
	Mon, 21 Dec 2026 22:01:53 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflS3-00000009HPq-304N
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 22:01:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 26DFC41663;
	Mon, 21 Dec 2026 22:01:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96E9B1F000D9;
	Mon, 21 Dec 2026 22:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890511;
	bh=E1poJvKYy5CAK3P1tIY5ej3Qm5x/eX/mP+dqPqXXE2o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oRnmrTOoD+s9ttdXEEgY628bwq7vkcg5m8lZY8uJa+oZmtTkSh7t4e/9B+DOJrA7c
	 cKSgud6D0V27+FSX/iBP6w5Cg3lbbzSYHzRbGZQaxnxxcBJBhxIz9iXZwmNQf5VBYn
	 qfKiqU4c3SOg8ZhEwaJPf5cpElYkGBkQLQwUUDMhMNC7p/s9v0TT0x0z+zNo4RZNQr
	 Ej0mACoiBJcCc6UWQhspUp/RZMhmDxV/3UjeIRS2motyrxyWO0OuU/eti4T/uBY1Wf
	 71kVyPDtPap2grlgx6ifawwz9M/vpeW0fjmWgZZKdI999Zto4M/7xXaxDbQbE+TyNS
	 tnXGqYfwzZhBA==
Message-ID: <sashiko-outbox-283381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] ARM: dts: zte: Declare nodes to enable the
 board's dwc2 controller
To: =?utf-8?b?U3RlZmFuIETDtnNpbmdlcg==?= <stefandoesinger@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261222-zx29usb-v2-5-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-5-24b72874c3e5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 22:01:50 +0000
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIEFSTTogZHRzOiB6dGU6IGJv
YXJkLXNwZWNpZmljIFVTQiBlbmFibGVtZW50IGFuZCBkcl9tb2RlIGluIFNvQwogIGR0c2kKLSBb
TG93XSBBUk06IGR0czogenRlOiBtaXNzaW5nIFNvQy1zcGVjaWZpYyBjb21wYXRpYmxlIG9uIGR3
YzIKICB1c2JAMTUwMDAwMCBub2RlCi0tCgpjb21taXQgOGY1Nzk1YzY3N2IwZjA4MDc2NzBhYmI3
Yzk3ZDM1NGM2YTkxNTUwNApBdXRob3I6IFN0ZWZhbiBEw7ZzaW5nZXIgPHN0ZWZhbmRvZXNpbmdl
ckBnbWFpbC5jb20+CgpBUk06IGR0czogenRlOiBEZWNsYXJlIG5vZGVzIHRvIGVuYWJsZSB0aGUg
Ym9hcmQncyBkd2MyIGNvbnRyb2xsZXIKClRoaXMgY29tbWl0IGFkZHMgdGhlIHNvY3N5cyBzeXNj
b24gbm9kZSBhbmQgdGhlIGR3YzIgVVNCIGNvbnRyb2xsZXIgbm9kZSB0bwp6eDI5NzUyMHYzLmR0
c2kuCgo+IGRpZmYgLS1naXQgYS9hcmNoL2FybS9ib290L2R0cy96dGUvengyOTc1MjB2My5kdHNp
IGIvYXJjaC9hcm0vYm9vdC9kdHMvenRlL3p4Mjk3NTIwdjMuZHRzaQo+IGluZGV4IGViYWMzY2Qx
MzdkZjQuLjJmYzg4OGIxMDAwNjUgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9hcm0vYm9vdC9kdHMvenRl
L3p4Mjk3NTIwdjMuZHRzaQo+ICsrKyBiL2FyY2gvYXJtL2Jvb3QvZHRzL3p0ZS96eDI5NzUyMHYz
LmR0c2kKClsgLi4uIF0KCj4gQEAgLTE3Niw1ICsxODUsMTkgQEAgdWFydDI6IHNlcmlhbEAxNDBk
MDAwIHsKPiAgCj4gIAkJCXN0YXR1cyA9ICJkaXNhYmxlZCI7Cj4gIAkJfTsKPiArCj4gKwkJdXNi
QDE1MDAwMDAgewo+ICsJCQljb21wYXRpYmxlID0gInNucHMsZHdjMiI7CgpbU2V2ZXJpdHk6IExv
d10KU2hvdWxkIHVzYkAxNTAwMDAwIGluY2x1ZGUgYSBTb0Mtc3BlY2lmaWMgY29tcGF0aWJsZSAo
c3VjaCBhcwoienRlLHp4Mjk3NTIwdjMtdXNiIikgYmVmb3JlIHRoZSBnZW5lcmljICJzbnBzLGR3
YzIiIGZhbGxiYWNrPwoKUGVyIERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy93cml0
aW5nLWJpbmRpbmdzLnJzdCwgU29DIGRldmljZXMKc2hvdWxkIHVzZSBhIFNvQy1zcGVjaWZpYyBj
b21wYXRpYmxlIGJlZm9yZSBhbnkgZmFsbGJhY2suICBXaXRoIG9ubHkKInNucHMsZHdjMiIsIGZ1
dHVyZSBrZXJuZWxzIGNhbm5vdCBtYXRjaCB6eDI5NzUyMHYzLXNwZWNpZmljIHF1aXJrcyBpbgpk
d2MyX29mX21hdGNoX3RhYmxlIHdpdGhvdXQgYnJlYWtpbmcgRFRCIGJhY2t3YXJkcyBjb21wYXRp
YmlsaXR5LgoKQWRkaW5nIGEgU29DLXNwZWNpZmljIGNvbXBhdGlibGUgYmVmb3JlICJzbnBzLGR3
YzIiIGluIGR3YzIueWFtbCByZXF1aXJlcwpubyBkcml2ZXIgY2hhbmdlIHRvZGF5LiAgQ29tbWl0
ICJBUk06IGR0czogenRlOiBEZWNsYXJlIHRoZSBIU0lDCmNvbnRyb2xsZXIgbm9kZSIgcmVwZWF0
cyBzdGFuZGFsb25lICJzbnBzLGR3YzIiIG9uIHVzYkAxNjAwMDAwIGFzIHdlbGwuCgo+ICsJCQly
ZWcgPSA8MHgwMTUwMDAwMCAweDQwMDAwPjsKPiArCQkJaW50ZXJydXB0cyA9IDxHSUNfU1BJIDQx
IElSUV9UWVBFX0xFVkVMX0hJR0g+Owo+ICsJCQljbG9ja3MgPSA8JnRvcGNybSBaWDI5NzUyMFYz
X1VTQl9XQ0xLPiwgPCZ0b3Bjcm0gWlgyOTc1MjBWM19VU0JfUENMSz47Cj4gKwkJCWNsb2NrLW5h
bWVzID0gIm90ZyIsICJ1dG1pIjsKPiArCQkJZHJfbW9kZSA9ICJwZXJpcGhlcmFsIjsKPiArCQkJ
cmVzZXRzID0gPCZ0b3Bjcm0gWlgyOTc1MjBWM19VU0JfUkVTRVQ+Owo+ICsJCQlyZXNldC1uYW1l
cyA9ICJkd2MyIjsKPiArCQkJcG93ZXItZG9tYWlucyA9IDwmc29jc3lzIFpYMjk3NTIwVjNfUERf
VVNCPjsKPiArCQkJcGh5cyA9IDwmdG9wY3JtIFpYMjk3NTIwVjNfVVNCX1BIWT47Cj4gKwkJCXBo
eS1uYW1lcyA9ICJ1c2IyLXBoeSI7Cj4gKwkJfTsKCltTZXZlcml0eTogTG93XQpTaG91bGQgdXNi
QDE1MDAwMDAgY2FycnkgYSBwaGFuZGxlIGxhYmVsIGFuZCBzdGF0dXMgPSAiZGlzYWJsZWQiIGhl
cmUsCndpdGggZW5hYmxlbWVudCBhbmQgZHJfbW9kZSA9ICJwZXJpcGhlcmFsIiBtb3ZlZCB0byB0
aGUgYm9hcmQgZHRzPwoKRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Nsb2NrL3p0
ZSx6eDI5NzUyMHYzLXRvcGNybS55YW1sIG5vdGVzCnRoYXQgdGhlIFVTQiBQSFkgbWF5IGJlIGFi
c2VudCBvbiBzb21lIGhhcmR3YXJlIHZhcmlhbnRzIGFuZCBuZXZlciBzaWduYWwKcmVhZHksIGNh
dXNpbmcgcGh5X3p4MjlfaW5pdCgpIHRvIGZhaWwgd2l0aCAtRVRJTUVET1VUIGlmIGR3YzIgcHJv
YmVzCnVuY29uZGl0aW9uYWxseS4KClBlcmlwaGVyYWwtb25seSBvcGVyYXRpb24gaXMgYWxzbyBh
IGJvYXJkLWxldmVsIGxpbWl0YXRpb24gZHVlIHRvIG1pc3NpbmcKVkJVUyBwb3dlciwgYW5kIHdp
dGhvdXQgYSBwaGFuZGxlIGxhYmVsIGJvYXJkcyBjYW5ub3QgY2xlYW5seSBvdmVycmlkZQpzdGF0
dXMgb3IgZHJfbW9kZSB0aGUgd2F5IHp4Mjk3NTIwdjMtZGxpbmstZHdyOTMybS5kdHMgZG9lcyBm
b3IgdWFydDEuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8j
L3BhdGNoc2V0LzIwMjYxMjIyLXp4Mjl1c2ItdjItMC0yNGI3Mjg3NGMzZTVAZ21haWwuY29tP3Bh
cnQ9NQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
cGh5Cg==
