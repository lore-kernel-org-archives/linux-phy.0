Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760F8606A33A
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Un5VopVC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNOYSNt5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=L7R7PT0nSo7H0SstKkeX5xYgNvG18gk6lnvCzvEotDM=; b=Un5VopVCe8TEsseZhe9mk5KMs3
	8agSNL5mlcGl6M+5Ogk21dc7xj203QtU8Q1JFlmSy36RuvJEDgwHC9VSZc6BJ+bBYlu9j02hT4JUN
	Qq6/IzN3Spy8UZXJ1mtRN25cJiixyMXp/dhiafWNKHHRoBXnhm9rgdfOvNeEFgNk+HJSok1QzhlMF
	XA3VyCcQusnKuBzw0pymWWW4ph9gKLADzvAjgHD2CiFVdsL2DHtQAO0GUN9Mget4h4KJQMMaSLLWI
	KEI0s+kXAPL0+aafRKvNbJ+xMR2eL4jUOP59rqzng5dAfU6UlrRE8jpmLATam8hTpjq+AfJuJFPNq
	w3HJtrug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWYv-0000000BKAl-0wTK;
	Tue, 15 Dec 2026 17:43:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWYt-0000000BKAW-2iJB
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:43:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 617064485D;
	Tue, 15 Dec 2026 17:43:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E47201F00936;
	Tue, 15 Dec 2026 17:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356618;
	bh=DUTpDUMCejtMXPbMoclHl5lpPERzi7LfVVACwodwH74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jNOYSNt5dkWU2CM9KrxYqF50J2g5csI+CVYBps4i1S7uMgrbjocYCEYimDLcy4GVZ
	 ebgxLdaR90DhFx+YdSL4sV9fFtpeQm//nDjVybbYm/H2IZrcsgFWizQVzWderROMMG
	 7SWd5huiEVsFXZZz3WRkYMdo4C4Hp0M7KTx8NFvqlKUY7PgHvhKT+oAjeJufwdHI5m
	 IQcOX7CMbrijvwa8RV9zfNhNkyuu/ygbqkVfy6mBXxUOeeK7NsSsurThcH6ChxFQP4
	 kTvi9Hfh8gIombntQqOIiDvKewp2ZLCxlGcYtncTJvSINbtouNhQVg32ckJnU+bjeT
	 EeKYurGcV3WHA==
Message-ID: <sashiko-outbox-271182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/14] ARM: dts: qcom: apq8074-dragonboard: enable
 the USB3 host
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb3-v2-14-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-14-355309fd8af2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:43:37 +0000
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIEFSTTogZHRzOiBxY29t
OiBhcHE4MDc0LWRyYWdvbmJvYXJkOiBVU0IgMy4wIGRldmljZXMgcGxhY2VkCiAgdW5kZXIgaHVi
XzJfMAotIFtMb3ddIEFSTTogZHRzOiBxY29tOiBhcHE4MDc0LWRyYWdvbmJvYXJkOiB1bmRlc2Ny
aWJlZCBodWIgcG9ydHMKICBtYXJrZWQgdW51c2VkCi0tCgpjb21taXQgZTFjMTNiNjkwMTU3ZGFl
MGQ3ZGNjNjA5YTJmMWI4OTNmZjhjMTNiZApBdXRob3I6IERtaXRyeSBCYXJ5c2hrb3YgPGRtaXRy
eS5iYXJ5c2hrb3ZAb3NzLnF1YWxjb21tLmNvbT4KCkFSTTogZHRzOiBxY29tOiBhcHE4MDc0LWRy
YWdvbmJvYXJkOiBlbmFibGUgdGhlIFVTQjMgaG9zdAoKVGhpcyBjb21taXQgZW5hYmxlcyB0aGUg
VVNCMyBEV0MzIGNvbnRyb2xsZXIgaW4gaG9zdCBtb2RlIHdpdGggYm90aCBQSFlzCmFuZCBkZXNj
cmliZXMgdGhlIG9uYm9hcmQgVFVTQjgwNDBBIGh1YiwgUEwyNzc1IFVTQi1TQVRBIGJyaWRnZSwg
QVg4ODE3OQpHYkUgY29udHJvbGxlciwgYW5kIHRoZWlyIDMuM1YgZml4ZWQgcmVndWxhdG9yIGlu
IERULgoKPiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm0vYm9vdC9kdHMvcWNvbS9xY29tLWFwcTgwNzQt
ZHJhZ29uYm9hcmQuZHRzIGIvYXJjaC9hcm0vYm9vdC9kdHMvcWNvbS9xY29tLWFwcTgwNzQtZHJh
Z29uYm9hcmQuZHRzCj4gaW5kZXggZDNhZTZjNmE2ZjgzZS4uMDgzZmQ4ZmEwYWVhMiAxMDA2NDQK
PiAtLS0gYS9hcmNoL2FybS9ib290L2R0cy9xY29tL3Fjb20tYXBxODA3NC1kcmFnb25ib2FyZC5k
dHMKPiArKysgYi9hcmNoL2FybS9ib290L2R0cy9xY29tL3Fjb20tYXBxODA3NC1kcmFnb25ib2Fy
ZC5kdHMKClsgLi4uIF0KCj4gQEAgLTQ3NywzICs0ODYsNTUgQEAgJnVzYl9oczJfcGh5IHsKPiAg
CWV4dGNvbiA9IDwmc21iYj47Cj4gIAlxY29tLGluaXQtc2VxID0gL2JpdHMvIDggPDB4MSAweDYz
PjsKPiAgfTsKPiArCj4gKyZ1c2IzIHsKPiArCWRyX21vZGUgPSAiaG9zdCI7Cj4gKwo+ICsJI2Fk
ZHJlc3MtY2VsbHMgPSA8MT47Cj4gKwkjc2l6ZS1jZWxscyA9IDwwPjsKPiArCj4gKwlzdGF0dXMg
PSAib2theSI7Cj4gKwo+ICsJLyogVEkgVFVTQjgwNDBBIGZvdXIgcG9ydCBodWIgKi8KPiArCWh1
Yl8yXzA6IGh1YkAxIHsKPiArCQljb21wYXRpYmxlID0gInVzYjQ1MSw4MDQzIjsKPiArCQlyZWcg
PSA8MT47Cj4gKwkJcGVlci1odWIgPSA8Jmh1Yl8zXzA+Owo+ICsJCXJlc2V0LWdwaW9zID0gPCZw
bTg5NDFfZ3Bpb3MgNiBHUElPX0FDVElWRV9MT1c+Owo+ICsJCXZkZC1zdXBwbHkgPSA8JnB3cl9j
XzNwMz47Cj4gKwkJI2FkZHJlc3MtY2VsbHMgPSA8MT47Cj4gKwkJI3NpemUtY2VsbHMgPSA8MD47
Cj4gKwo+ICsJCS8qIFByb2xpZmljIFBMMjc3NSBVU0ItU0FUQSBicmlkZ2Ugb24gdGhlIEROMCBw
b3J0ICovCj4gKwkJZGV2aWNlQDEgewo+ICsJCQljb21wYXRpYmxlID0gInVzYjY3YiwyNzc1IjsK
PiArCQkJcmVnID0gPDE+Owo+ICsJCQlyZXNldC1ncGlvcyA9IDwmcG04OTQxX2dwaW9zIDEwIEdQ
SU9fQUNUSVZFX0xPVz47Cj4gKwkJCXZkZC1zdXBwbHkgPSA8JnB3cl9jXzNwMz47Cj4gKwkJfTsK
PiArCj4gKwkJLyogQVNJWCBBWDg4MTc5IFVTQi1HYkUgY29udHJvbGxlciBvbiB0aGUgRE4yIHBv
cnQgKi8KPiArCQlldGhlcm5ldEAzIHsKPiArCQkJY29tcGF0aWJsZSA9ICJ1c2JiOTUsMTc5MCI7
Cj4gKwkJCXJlZyA9IDwzPjsKPiArCQkJcmVzZXQtZ3Bpb3MgPSA8JnBtODk0MV9ncGlvcyA5IEdQ
SU9fQUNUSVZFX0xPVz47Cj4gKwkJCXZkZC1zdXBwbHkgPSA8JnB3cl9jXzNwMz47Cj4gKwkJfTsK
PiArCX07CgpbU2V2ZXJpdHk6IExvd10KV2lsbCBhZGRpbmcgY2hpbGQgZGV2aWNlIG5vZGVzIGZv
ciBwb3J0cyAxIGFuZCAzIHdpdGhvdXQgYSBwb3J0cyBPRiBncmFwaApjYXVzZSBVU0IgY29yZSB0
byB0cmVhdCBwb3J0cyAyIGFuZCA0IG9mIHRoaXMgZm91ci1wb3J0IGh1YiBhcyB1bnVzZWQ/CgpP
bmNlIGFueSBjaGlsZCBub2RlIGhhcyBhIHJlZyBwcm9wZXJ0eSwgdXNiX29mX2hhc19kZXZpY2Vz
X29yX2dyYXBoKCkKcmV0dXJucyB0cnVlIGFuZCB1c2Jfb2ZfZ2V0X2Nvbm5lY3RfdHlwZSgpIGRl
ZmF1bHRzIHVuZGVzY3JpYmVkIHBvcnRzIHRvClVTQl9QT1JUX05PVF9VU0VELiAgc2V0X3VzYl9w
b3J0X3JlbW92YWJsZSgpIHRoZW4gbWFya3MgZXh0ZXJuYWwgZGV2aWNlcwpwbHVnZ2VkIGludG8g
cG9ydHMgMiBvciA0IGFzIERFVklDRV9GSVhFRCBpbnN0ZWFkIG9mIERFVklDRV9SRU1PVkFCTEUu
CgpEZXNjcmliaW5nIGV4dGVybmFsIGRvd25zdHJlYW0gcG9ydHMgd2l0aCBhIHBvcnRzIE9GIGdy
YXBoIG9uIHdoaWNoZXZlcgpodWIgbm9kZSBob2xkcyB0aGVzZSBjaGlsZCBkZXZpY2VzIGF2b2lk
cyB0aGlzLgoKPiArCj4gKwlodWJfM18wOiBodWJAMiB7Cj4gKwkJY29tcGF0aWJsZSA9ICJ1c2I0
NTEsODA0MSI7Cj4gKwkJcmVnID0gPDI+Owo+ICsJCXBlZXItaHViID0gPCZodWJfMl8wPjsKPiAr
CQlyZXNldC1ncGlvcyA9IDwmcG04OTQxX2dwaW9zIDYgR1BJT19BQ1RJVkVfTE9XPjsKPiArCQl2
ZGQtc3VwcGx5ID0gPCZwd3JfY18zcDM+Owo+ICsJfTsKPiArfTsKCltTZXZlcml0eTogTWVkaXVt
XQpTaG91bGQgZGV2aWNlQDEgYW5kIGV0aGVybmV0QDMgYmUgY2hpbGRyZW4gb2YgaHViXzNfMCBp
bnN0ZWFkIG9mIGh1Yl8yXzA/CgpCb3RoIHRoZSBQTDI3NzUgU0FUQSBicmlkZ2UgYW5kIHRoZSBB
WDg4MTc5IEdiRSBjb250cm9sbGVyIGFyZSBTdXBlclNwZWVkCmRldmljZXMgYW5kIGVudW1lcmF0
ZSB1bmRlciBodWJfM18wIHdpdGggdXNiM19zc19waHkgZW5hYmxlZC4gIEJlY2F1c2UKdXNiX29m
X2dldF9kZXZpY2Vfbm9kZSgpIG9ubHkgY2hlY2tzIGRpcmVjdCBjaGlsZHJlbiBvZiB0aGUgcGFy
ZW50IGh1YiwKYm90aCBnZXQgZGV2Lm9mX25vZGUgPT0gTlVMTCBhbmQgb25ib2FyZF9kZXZfdXNi
ZGV2X2RyaXZlciBuZXZlciBiaW5kcy4KCkJlY2F1c2UgaHViXzJfMCBvd25zIHRoZWlyIHBsYXRm
b3JtIGRldmljZXMgd2l0aCBhbiBlbXB0eSB1ZGV2X2xpc3QsCnVuYmluZGluZyBvciBkaXNjb25u
ZWN0aW5nIGh1Yl8yXzAgcnVucyBvbmJvYXJkX2Rldl9wb3dlcl9vZmYoKSBhbmQKYXNzZXJ0cyBy
ZXNldCBvbiB0aGUgYWN0aXZlIFN1cGVyU3BlZWQgZGV2aWNlcyB3aXRob3V0IHVuYmluZGluZyB0
aGVtLgpheDg4MTc5X2dldF9tYWNfYWRkcigpIGFsc28gY2Fubm90IHJlYWQgYSBEVCBNQUMgYWRk
cmVzcyB3aXRob3V0IG9mX25vZGUuCgpNb3ZpbmcgZGV2aWNlQDEgYW5kIGV0aGVybmV0QDMgKHdp
dGggI2FkZHJlc3MtY2VsbHMgYW5kICNzaXplLWNlbGxzKSB1bmRlcgpodWJfM18wIGF0dGFjaGVz
IHRoZW0gdG8gdGhlIGh1YiB0aGV5IGFjdHVhbGx5IGVudW1lcmF0ZSBvbi4KCi0tIApTYXNoaWtv
IEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTUtbXNt
ODk3NC11c2IzLXYyLTAtMzU1MzA5ZmQ4YWYyQG9zcy5xdWFsY29tbS5jb20/cGFydD0xNAoKLS0g
CmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
