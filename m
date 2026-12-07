Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91606606A336
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 12:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QhVAV2XH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EPzaQzA5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wYr2hqOD1QKcRXzWe3JxDlj/5r3ZNflg1IZF+PxgwLk=; b=QhVAV2XHMHzQnxykV1EI6CfBeJ
	V5ARO160QEg55vc7pAfLGhV6Z7BOCfsuWVPUm9y7UZV6ddBc8j+D0H8AfD/F9HJkEAtCchgOW5+tx
	C/KEgU/jMXcCJlEwJNJLidTNo042w2GVjPk30LnuX0l+XA698LtIBo8VUU2f47cnH0RS9w6+3TTTE
	SBwL7Ky7tUJekjsJ88R80hJP2Nqm8MCM3i0khP79E5dA8xYuY/YEY5dfM5jehb84OXbI+WYfBLGoM
	bO0UIAK6B/Yz5E/LK+U/ZVe+8I86KHc5rz3i3270/6mTjvZHn1mUYF6wz+hnEIzY3Jfx5lWKTdMq8
	aQx8M4Hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXa8-00000005YVj-1N4Q;
	Mon, 07 Dec 2026 12:12:36 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXa7-00000005YVY-0lzx
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 12:12:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CA2DC43B7C;
	Mon,  7 Dec 2026 12:12:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897681F00A07;
	Mon,  7 Dec 2026 12:12:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796645554;
	bh=arouqxuJfzBqhUkuumzxFEp5KiAsvqxAQi8krCfVO4k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EPzaQzA56kLNYsDRuWLAVGN9T6DdPhI1mZUJ9PaStEDV8hkKv2CF7G5t+E1yJmCLF
	 6znMD6QXJuk9C6rmwmLVm+hk2rX8IHdvGN/wMHQFK2/BqEt6EHHyuhFn/o2f52NZxH
	 eOljzIXJfn53fljLv+5VRKLe6N9X4qDBfh+Vx4c+Xnue+JS/awZeP7v2Sta7ZT8wN/
	 pVkZ2oOWZov1XGma/J87Dh3DNkpXXHpb9fuGdX4pwtCxJcErhZYFxprTYFfDjTLiRT
	 gF8EhsYOKkJU3uWuB/wykYCLEMD+pAFFSNeO8B1r+nlWPZ4XkTT4i5WhKZ0We4rt82
	 d65ccg7+IScyQ==
Date: Mon, 7 Dec 2026 17:42:22 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>, 
	Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Niklas Cassel <cassel@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, mhi@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-phy@lists.infradead.org, Anvita T <anvita.t@oss.qualcomm.com>
Subject: Re: [PATCH 00/11] PCI: qcom-ep: Add Nord PCIe Endpoint controller
 support
Message-ID: <axaiLjFR6a3bMrTo@debian>
References: <20261122-nord_ep-v1-0-6d8839ffa9aa@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261122-nord_ep-v1-0-6d8839ffa9aa@oss.qualcomm.com>
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBOb3YgMjIsIDIwMjYgYXQgMDg6MjY6MTNBTSArMDUzMCwgS3Jpc2huYSBDaGFpdGFu
eWEgQ2h1bmRydSB3cm90ZToKPiBUaGUgUXVhbGNvbW0gTm9yZCBwbGF0Zm9ybSBoYXMgZm91ciBQ
Q0llIGNvbnRyb2xsZXJzIChBL0IvQy9EKSB0aGF0IGNhbgo+IG9wZXJhdGUgZWl0aGVyIGFzIHJv
b3QgY29tcGxleCBvciBhcyBlbmRwb2ludC4gVGhlIHJvb3QtY29tcGxleCBzdXBwb3J0Cj4gd2Fz
IGFkZGVkIGVhcmxpZXI7IHRoaXMgc2VyaWVzIGVuYWJsZXMgZW5kcG9pbnQgbW9kZSBvbiB0b3Ag
b2YgaXQuCj4gCj4gQnJpbmdpbmcgdXAgZW5kcG9pbnQgbW9kZSB0b3VjaGVzIHNldmVyYWwgc3Vi
c3lzdGVtcywgc28gdGhlIHNlcmllcyBpcwo+IGFycmFuZ2VkIGFzIGEgc2V0IG9mIGdlbmVyaWMs
IGluZGVwZW5kZW50bHktdXNlZnVsIGNoYW5nZXMgZm9sbG93ZWQgYnkKPiB0aGUgTm9yZC1zcGVj
aWZpYyBlbmFibGVtZW50Ogo+IAo+IEdlbmVyaWMgKHVzZWZ1bCB0byBhbnkgcGxhdGZvcm0sIGNh
biBiZSByZXZpZXdlZC9hcHBsaWVkIG9uIHRoZWlyIG93bik6Cj4gLSBQQ0k6IGVwZi1taGk6IFBh
c3MgdGhlIGFjdHVhbCBudW1iZXIgb2YgTVNJIHZlY3RvcnMgdG8gcGNpX2VwY19zZXRfbXNpKCkK
PiAgICAgIEZpeCBhIHByZS1leGlzdGluZyBkb3VibGUtZW5jb2Rpbmcgb2YgdGhlIE1TSSBjb3Vu
dDsgYSBwcmVyZXF1aXNpdGUKPiAgICAgIGZvciB0aGUgTVNJLVggcGF0Y2ggYmVsb3cgdG8gcmVx
dWVzdCB0aGUgY29ycmVjdCB2ZWN0b3IgY291bnQuCj4gLSBQQ0k6IHFjb20tZXA6IEFkZCBNU0kt
WCBzdXBwb3J0Cj4gICAgICBBZHZlcnRpc2UgYW4gTVNJLVgtY2FwYWJsZSBlcGNfZmVhdHVyZXMg
dmFyaWFudCBhbmQgcm91dGUKPiAgICAgIFBDSV9JUlFfTVNJWCBpbiAtPnJhaXNlX2lycSgpLiBO
byBjaGFuZ2UgZm9yIGV4aXN0aW5nIFNvQ3MuCj4gLSBQQ0k6IGR3YzogUHJlc2VydmUgZ2x1ZS1w
cm92aWRlZCBlRE1BIEhETUEgY2hhbm5lbCBzZXBhcmF0aW9uCj4gICAgICBkd19wY2llX2VkbWFf
aW5pdF9kYXRhKCkgaGFyZGNvZGVkIHRoZSBIRE1BIGNoYW5uZWwgcmVnaXN0ZXIKPiAgICAgIHNl
cGFyYXRpb24gKGNoX3NwYWNlX3N6KSB0byAyNTYgYnl0ZXMsIG92ZXJ3cml0aW5nIGFueXRoaW5n
IGEgZ2x1ZQo+ICAgICAgZHJpdmVyIHByb2dyYW1tZWQuIE9ubHkgYXBwbHkgdGhlIGRlZmF1bHQg
d2hlbiBpdCBpcyB1bnNldCwgc28gYQo+ICAgICAgZ2x1ZSBkcml2ZXIgY2FuIGRlc2NyaWJlIGhh
cmR3YXJlIHRoYXQgc3BhY2VzIHRoZSBwZXItY2hhbm5lbAo+ICAgICAgcmVnaXN0ZXIgYmxvY2tz
IGZ1cnRoZXIgYXBhcnQuIEJ1aWxkcyBvbiB0aGUgcmVjZW50bHkgbWVyZ2VkCj4gICAgICBDaGFu
bmVsIFNlcGFyYXRpb24gc3VwcG9ydC4KPiAtIFBDSTogZXBmLW1oaTogQWRkIE1TSS1YIHN1cHBv
cnQKPiAgICAgIExldCB0aGUgTUhJIGVuZHBvaW50IGZ1bmN0aW9uIHJhaXNlIE1TSS1YIHdoZW4g
dGhlIGNvbnRyb2xsZXIKPiAgICAgIHN1cHBvcnRzIGl0LCB1c2luZyBhIGRlZGljYXRlZCBNU0kt
WCBCQVIgZnJvbSBhbiBvcHRpb25hbCAibXNpeCIKPiAgICAgIHJlZ2lvbi4gRmFsbHMgYmFjayB0
byBNU0kgb3RoZXJ3aXNlLgo+IC0gcGh5OiBxY29tOiBxbXAtcGNpZTogQWRkIFBDSWUgZW5kcG9p
bnQgbW9kZSBzdXBwb3J0Cj4gICAgICBBZGQgYSAuc2V0X21vZGUoKSBob29rIGFuZCBhbiBvcHRp
b25hbCBwZXItY29uZmlnIEVQLW1vZGUgdGFibGUKPiAgICAgIGRlbHRhLCBhcHBsaWVkIGFzIGEg
c2Vjb25kIHBhc3Mgb3ZlciB0aGUgUExML1RYUlhaL1BDUyBibG9ja3Mgd2hlbgo+ICAgICAgdGhl
IFBIWSBpcyBwdXQgaW50byBlbmRwb2ludCBtb2RlIGJlZm9yZSBwb3dlci1vbi4KPiAKPiBOb3Jk
LXNwZWNpZmljIGVuYWJsZW1lbnQ6Cj4gICAtIGR0LWJpbmRpbmdzOiBQQ0k6IHFjb20tZXA6IEFk
ZCBOb3JkIFBDSWUgRW5kcG9pbnQKPiAgIC0gUENJOiBxY29tLWVwOiBBZGQgTm9yZCBQQ0llIEVu
ZHBvaW50IGNvbnRyb2xsZXIgc3VwcG9ydAo+ICAgICAoSERNQSwgTk9fU05PT1Agb3ZlcnJpZGUs
IE1ISSBSQU0gcGFyaXR5LWNoZWNrIGRpc2FibGUsIE1TSS1YLCBhbmQKPiAgICAgIHRoZSA0SyBI
RE1BIGNoYW5uZWwgc2VwYXJhdGlvbiB2aWEgZWRtYS5jaF9zcGFjZV9zeikKPiAgIC0gUENJOiBl
cGYtbWhpOiBBZGQgTm9yZCBlbmRwb2ludCBzdXBwb3J0Cj4gICAtIGJ1czogbWhpOiBob3N0OiBw
Y2lfZ2VuZXJpYzogQWRkIHN1cHBvcnQgZm9yIFF1YWxjb21tIE5vcmQKPiAgICAgKGxldHMgYSBM
aW51eCBob3N0IGVudW1lcmF0ZSBhbmQgZHJpdmUgdGhlIE5vcmQgZW5kcG9pbnQgb3ZlciBNSEkp
Cj4gICAtIHBoeTogcWNvbTogcW1wLXBjaWU6IEFkZCBOb3JkIGVuZHBvaW50IG1vZGUgaW5pdCBz
ZXF1ZW5jZXMKPiAgIC0gYXJtNjQ6IGR0czogcWNvbTogbm9yZDogQWRkIFBDSWUgZW5kcG9pbnQg
bm9kZXMgKGRpc2FibGVkIGJ5IGRlZmF1bHQpCj4gCj4gU2lnbmVkLW9mZi1ieTogS3Jpc2huYSBD
aGFpdGFueWEgQ2h1bmRydSA8a3Jpc2huYS5jaHVuZHJ1QG9zcy5xdWFsY29tbS5jb20+CgpUaGlz
IHNlcmllcyBpcyBjbGVhcmx5IG5vdCB2MS4gUGxlYXNlIHJldmlzaW9uIHRoZSBjaGFuZ2VzIHBy
b3Blcmx5IGFuZCBhZGQKY2hhbmdlbG9ncy4KCi0gTWFuaQoKLS0gCuCuruCuo+Cuv+CuteCuo+Cv
jeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7gr40KCi0tIApsaW51eC1waHkgbWFpbGlu
ZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
