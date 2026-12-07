Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA00B606A330
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 12:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k8fLtO44;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFLD1726
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+uCULfq4dfHWzIHsOIr1EtF63glFdYdqM3STjU03nLI=; b=k8fLtO44+4+sVE32na2thKY0ZK
	Yue5+aOUA/WI9XgSKe34hu1y5VZinRxmdGJz2BxMDuQz/9wYtymKxqVfpvtYxdrD+uXRKL6paR84c
	3puBcqen58Ku6pjDX3xM/lUvOW7ByObQjRAzzADt6K+U3hvBwQ4zUt90Maqr68WPgKw0rGvRxEF7H
	l6zupHZ/IrjhEr6F0ej0VSc9dEdc4F9OXdGQfxTAG5c6ojPF6FvsTrH885clvXGwNV1izTH9vTn8I
	/WQ/pEidBDm4D+tT/rXoKqq88nkQ6+RTndungznn/tFQZhSO/zl/55J+F5uAPPYZr9BKaXIVTd+h2
	P/LwBwtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXjR-00000005aST-2NRV;
	Mon, 07 Dec 2026 12:22:13 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXjP-00000005aQs-2kQl
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 12:22:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1DC2F60618;
	Mon,  7 Dec 2026 12:22:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DD531F0093B;
	Mon,  7 Dec 2026 12:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646130;
	bh=WtpiQDRKF6u2sBv88x1Of45wnucR5H1FWNRB8i/gN3Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EFLD1726UwC/eVPXXXM9RCWYzSvvM0VandYlrkk9W2qlGFMFSKiOYbNizwtSj5OHg
	 ZyaZ/SOW9zZrNmB3CpKlFt1mwWdaRjpBDNrSzIH6Ml5zD2RgmnuddKtXRAy/WIwmiZ
	 wIwLCi6x/pU4/AjcCbxl2AUPx2RauzO/T0VyKnUVDQS17I3ryq+VgcEneH876DM7wb
	 N98h+g8hc4WFnsCQLK4fMmAuJHBDPjT0mbFIuHNHFIY8S0vpgRDEF54O0B5BPsw8+j
	 LjcealvhRo4pD9VcTE0R9wfHpa4kvsifPgl+93iSpLh0zhU4toWQ52+gA0SKgVnq7X
	 0weviMMlWBjMQ==
Date: Mon, 7 Dec 2026 17:51:58 +0530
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
Message-ID: <axakxQG3x94R_V6F@debian>
References: <20261122-nord_ep-v1-0-6d8839ffa9aa@oss.qualcomm.com>
 <axaiLjFR6a3bMrTo@debian>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axaiLjFR6a3bMrTo@debian>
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

T24gTW9uLCBEZWMgMDcsIDIwMjYgYXQgMDU6NDI6MjJQTSArMDUzMCwgTWFuaXZhbm5hbiBTYWRo
YXNpdmFtIHdyb3RlOgo+IE9uIFN1biwgTm92IDIyLCAyMDI2IGF0IDA4OjI2OjEzQU0gKzA1MzAs
IEtyaXNobmEgQ2hhaXRhbnlhIENodW5kcnUgd3JvdGU6Cj4gPiBUaGUgUXVhbGNvbW0gTm9yZCBw
bGF0Zm9ybSBoYXMgZm91ciBQQ0llIGNvbnRyb2xsZXJzIChBL0IvQy9EKSB0aGF0IGNhbgo+ID4g
b3BlcmF0ZSBlaXRoZXIgYXMgcm9vdCBjb21wbGV4IG9yIGFzIGVuZHBvaW50LiBUaGUgcm9vdC1j
b21wbGV4IHN1cHBvcnQKPiA+IHdhcyBhZGRlZCBlYXJsaWVyOyB0aGlzIHNlcmllcyBlbmFibGVz
IGVuZHBvaW50IG1vZGUgb24gdG9wIG9mIGl0Lgo+ID4gCj4gPiBCcmluZ2luZyB1cCBlbmRwb2lu
dCBtb2RlIHRvdWNoZXMgc2V2ZXJhbCBzdWJzeXN0ZW1zLCBzbyB0aGUgc2VyaWVzIGlzCj4gPiBh
cnJhbmdlZCBhcyBhIHNldCBvZiBnZW5lcmljLCBpbmRlcGVuZGVudGx5LXVzZWZ1bCBjaGFuZ2Vz
IGZvbGxvd2VkIGJ5Cj4gPiB0aGUgTm9yZC1zcGVjaWZpYyBlbmFibGVtZW50Ogo+ID4gCj4gPiBH
ZW5lcmljICh1c2VmdWwgdG8gYW55IHBsYXRmb3JtLCBjYW4gYmUgcmV2aWV3ZWQvYXBwbGllZCBv
biB0aGVpciBvd24pOgo+ID4gLSBQQ0k6IGVwZi1taGk6IFBhc3MgdGhlIGFjdHVhbCBudW1iZXIg
b2YgTVNJIHZlY3RvcnMgdG8gcGNpX2VwY19zZXRfbXNpKCkKPiA+ICAgICAgRml4IGEgcHJlLWV4
aXN0aW5nIGRvdWJsZS1lbmNvZGluZyBvZiB0aGUgTVNJIGNvdW50OyBhIHByZXJlcXVpc2l0ZQo+
ID4gICAgICBmb3IgdGhlIE1TSS1YIHBhdGNoIGJlbG93IHRvIHJlcXVlc3QgdGhlIGNvcnJlY3Qg
dmVjdG9yIGNvdW50Lgo+ID4gLSBQQ0k6IHFjb20tZXA6IEFkZCBNU0ktWCBzdXBwb3J0Cj4gPiAg
ICAgIEFkdmVydGlzZSBhbiBNU0ktWC1jYXBhYmxlIGVwY19mZWF0dXJlcyB2YXJpYW50IGFuZCBy
b3V0ZQo+ID4gICAgICBQQ0lfSVJRX01TSVggaW4gLT5yYWlzZV9pcnEoKS4gTm8gY2hhbmdlIGZv
ciBleGlzdGluZyBTb0NzLgo+ID4gLSBQQ0k6IGR3YzogUHJlc2VydmUgZ2x1ZS1wcm92aWRlZCBl
RE1BIEhETUEgY2hhbm5lbCBzZXBhcmF0aW9uCj4gPiAgICAgIGR3X3BjaWVfZWRtYV9pbml0X2Rh
dGEoKSBoYXJkY29kZWQgdGhlIEhETUEgY2hhbm5lbCByZWdpc3Rlcgo+ID4gICAgICBzZXBhcmF0
aW9uIChjaF9zcGFjZV9zeikgdG8gMjU2IGJ5dGVzLCBvdmVyd3JpdGluZyBhbnl0aGluZyBhIGds
dWUKPiA+ICAgICAgZHJpdmVyIHByb2dyYW1tZWQuIE9ubHkgYXBwbHkgdGhlIGRlZmF1bHQgd2hl
biBpdCBpcyB1bnNldCwgc28gYQo+ID4gICAgICBnbHVlIGRyaXZlciBjYW4gZGVzY3JpYmUgaGFy
ZHdhcmUgdGhhdCBzcGFjZXMgdGhlIHBlci1jaGFubmVsCj4gPiAgICAgIHJlZ2lzdGVyIGJsb2Nr
cyBmdXJ0aGVyIGFwYXJ0LiBCdWlsZHMgb24gdGhlIHJlY2VudGx5IG1lcmdlZAo+ID4gICAgICBD
aGFubmVsIFNlcGFyYXRpb24gc3VwcG9ydC4KPiA+IC0gUENJOiBlcGYtbWhpOiBBZGQgTVNJLVgg
c3VwcG9ydAo+ID4gICAgICBMZXQgdGhlIE1ISSBlbmRwb2ludCBmdW5jdGlvbiByYWlzZSBNU0kt
WCB3aGVuIHRoZSBjb250cm9sbGVyCj4gPiAgICAgIHN1cHBvcnRzIGl0LCB1c2luZyBhIGRlZGlj
YXRlZCBNU0ktWCBCQVIgZnJvbSBhbiBvcHRpb25hbCAibXNpeCIKPiA+ICAgICAgcmVnaW9uLiBG
YWxscyBiYWNrIHRvIE1TSSBvdGhlcndpc2UuCj4gPiAtIHBoeTogcWNvbTogcW1wLXBjaWU6IEFk
ZCBQQ0llIGVuZHBvaW50IG1vZGUgc3VwcG9ydAo+ID4gICAgICBBZGQgYSAuc2V0X21vZGUoKSBo
b29rIGFuZCBhbiBvcHRpb25hbCBwZXItY29uZmlnIEVQLW1vZGUgdGFibGUKPiA+ICAgICAgZGVs
dGEsIGFwcGxpZWQgYXMgYSBzZWNvbmQgcGFzcyBvdmVyIHRoZSBQTEwvVFhSWFovUENTIGJsb2Nr
cyB3aGVuCj4gPiAgICAgIHRoZSBQSFkgaXMgcHV0IGludG8gZW5kcG9pbnQgbW9kZSBiZWZvcmUg
cG93ZXItb24uCj4gPiAKPiA+IE5vcmQtc3BlY2lmaWMgZW5hYmxlbWVudDoKPiA+ICAgLSBkdC1i
aW5kaW5nczogUENJOiBxY29tLWVwOiBBZGQgTm9yZCBQQ0llIEVuZHBvaW50Cj4gPiAgIC0gUENJ
OiBxY29tLWVwOiBBZGQgTm9yZCBQQ0llIEVuZHBvaW50IGNvbnRyb2xsZXIgc3VwcG9ydAo+ID4g
ICAgIChIRE1BLCBOT19TTk9PUCBvdmVycmlkZSwgTUhJIFJBTSBwYXJpdHktY2hlY2sgZGlzYWJs
ZSwgTVNJLVgsIGFuZAo+ID4gICAgICB0aGUgNEsgSERNQSBjaGFubmVsIHNlcGFyYXRpb24gdmlh
IGVkbWEuY2hfc3BhY2Vfc3opCj4gPiAgIC0gUENJOiBlcGYtbWhpOiBBZGQgTm9yZCBlbmRwb2lu
dCBzdXBwb3J0Cj4gPiAgIC0gYnVzOiBtaGk6IGhvc3Q6IHBjaV9nZW5lcmljOiBBZGQgc3VwcG9y
dCBmb3IgUXVhbGNvbW0gTm9yZAo+ID4gICAgIChsZXRzIGEgTGludXggaG9zdCBlbnVtZXJhdGUg
YW5kIGRyaXZlIHRoZSBOb3JkIGVuZHBvaW50IG92ZXIgTUhJKQo+ID4gICAtIHBoeTogcWNvbTog
cW1wLXBjaWU6IEFkZCBOb3JkIGVuZHBvaW50IG1vZGUgaW5pdCBzZXF1ZW5jZXMKPiA+ICAgLSBh
cm02NDogZHRzOiBxY29tOiBub3JkOiBBZGQgUENJZSBlbmRwb2ludCBub2RlcyAoZGlzYWJsZWQg
YnkgZGVmYXVsdCkKPiA+IAo+ID4gU2lnbmVkLW9mZi1ieTogS3Jpc2huYSBDaGFpdGFueWEgQ2h1
bmRydSA8a3Jpc2huYS5jaHVuZHJ1QG9zcy5xdWFsY29tbS5jb20+Cj4gCj4gVGhpcyBzZXJpZXMg
aXMgY2xlYXJseSBub3QgdjEuIFBsZWFzZSByZXZpc2lvbiB0aGUgY2hhbmdlcyBwcm9wZXJseSBh
bmQgYWRkCj4gY2hhbmdlbG9ncy4KPiAKCkFwb2xvZ2llcy4gVGhpcyBpcyBzdGlsbCB2MSBhbmQg
djIgaXMgbm90IHNlbnQgeWV0LiBJZ25vcmUgYWJvdmUgY29tbWVudC4KCi0gTWFuaQoKLS0gCuCu
ruCuo+Cuv+CuteCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7gr40KCi0tIAps
aW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBz
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
