Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B4F606A330
	for <linux-phy@archiver.kernel.org>; Sat, 12 Dec 2026 08:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wipygv9f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/eTztfjpQsu9cAWKC/Lqn26Ezm4DUd60uSGwJoHI2BI=; b=wipygv9fKcKNH5LmfXgsq/hChM
	jVr6xvJ655VCya8tTLw20L1/+DEBTLyJ4AgRE86qelabORefhwgj39XVfAy0WFEtkInh7Zpf3ema1
	ideQj0odtNVQoWTyb5slB+oBH2srwWqsfwbz6aM3mS+rmYTJiwIZPtGrpsgwUmEnkwYOuHNnYohh8
	it6vSBKR+o3vLFkf8TNuSN/SvU5Ymijlkjl4x0/Kw5slsLw81KqxyNncT5R75qHcc55IzFK8/lLKz
	JM3v55h7Gn33JjCGCWOrtWBz5Mgn1i6IMrpC4jRgk5/QmeJ9zhd5HxEqWKIJpAS2U4ZeOKEE1+OGT
	hK7CzCsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcITh-00000002hdL-036L;
	Sat, 12 Dec 2026 08:29:13 +0000
Received: from smtp25.cstnet.cn ([159.226.251.25] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcITb-00000002hbu-30nf
	for linux-phy@lists.infradead.org;
	Sat, 12 Dec 2026 08:29:12 +0000
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowABX8rfOBR1rRsgTAw--.5928S2;
	Sat, 12 Dec 2026 16:29:03 +0800 (CST)
Message-ID: <215f370b1d1314f890f89a53407ffec4ce951374.camel@iscas.ac.cn>
Subject: Re: [PATCH v6 0/2] phy: add support for TH1520 USB PHY
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,  Manivannan Sadhasivam	 <mani@kernel.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Wei Fu <wefu@redhat.com>,  Drew Fustini
 <dfustini@tenstorrent.com>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Han Gao <rabenda.cn@gmail.com>, Conor Dooley	
 <conor.dooley@microchip.com>, Drew Fustini <fustini@kernel.org>, Manivannan
 Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 16:29:02 +0800
In-Reply-To: <20261203-b4-th1520-usb-phy-v6-0-2f78f81d6d78@iscas.ac.cn>
References: <20261203-b4-th1520-usb-phy-v6-0-2f78f81d6d78@iscas.ac.cn>
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: zQCowABX8rfOBR1rRsgTAw--.5928S2
X-Coremail-Antispam: 1UD129KBjvJXoWxZF1DCw1fJFW8Jw43WFy3Jwb_yoW5GFWfpa
	98Gr4Fkr4DtFnI9a1fGr18Ca4Fy3Zaqry5GFyfK345Za15uF18X3sxKr98Zr4DWrW8Zay7
	K3W5uF1S9Fn7ArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvGb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVAC
	Y4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJV
	W8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
	wI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr
	0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY
	17CE14v26r4a6rW5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcV
	C0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY
	6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa
	73UjIFyTuYvjxUqiFxDUUUU
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_002908_222314_CBDEFD11 
X-CRM114-Status: GOOD (  17.58  )
X-Spam-Score: -1.9 (-)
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5ZyoIDIwMjYtMTItMDPlm5vnmoQgMDA6MzggKzA4MDDvvIxJY2Vub3d5IFpoZW5n5YaZ6YGT77ya
Cj4gVGhpcyBwYXRjaHNldCBpcyBzcGxpdCBmcm9tIHRoZSAiQWRkIFRIMTUyMCBVU0Igc3VwcG9y
dCIgcGF0Y2hzZXQsCj4gd2l0aCBvbmx5IHRoZSBQSFkgYmluZGluZy9kcml2ZXIgcGFydC4KCkdl
bnRseSBwaW5nLiBUaGUgYmluZGluZyBwYXRjaCBoYXMgYWxyZWFkeSByZWNlaXZlZCBhbiBBQ0sg
ZnJvbSBhIGJpbmRpbmcKbWFpbnRhaW5lciBhbmQgdGhlIGRyaXZlciBwYXRjaCByZWNlaXZlZCBh
IFItYiB0YWcgZnJvbSBhIFBIWSByZXZpZXdlci4KClRoYW5rcywKSWNlbm93eQoKPiAKPiAtLS0K
PiBDaGFuZ2VzIGluIHY2Ogo+IC0gUmVtb3ZlZCBgYmluZGluZyBmb3JgIGluIHRoZSBiaW5kaW5n
IGNvbW1pdCdzIHN1YmplY3QgcGVyIFNhc2hpa28KPiAgIHN1Z2dlc3Rpb24uCj4gLSBSZW1vdmVk
IEtjb25maWcgZGVwZW5kZW5jeSBvbiBSRVNFVF9DT05UUk9MTEVSIGFzIHN1Z2dlc3RlZCBieQo+
ICAgUGhpbGlwcC4KPiAtIExpbmsgdG8gdjU6IGh0dHBzOi8vcGF0Y2gubXNnaWQubGluay8yMDI2
MTEzMC1iNC10aDE1MjAtdXNiLXBoeS12NS0wLTIzMGEwNWI3ZTViZkBpc2Nhcy5hYy5jbgo+IAo+
IENoYW5nZXMgaW4gdjU6Cj4gLSBSZW1vdmVkIHRoZSBwbGF0Zm9ybSBkZXZpY2UgcG9pbnRlciBp
biB0aGUgUEhZIGRhdGEgc3RydWN0IGFzIGl0J3MKPiAgIG5ldmVyIHVzZWQuCj4gLSBBZGRlZCBE
cmV3J3MgYW5kIE1hbml2YW5uYW4ncyBSLWIgdG8gdGhlIGRyaXZlci4KPiAtIExpbmsgdG8gdjQ6
IGh0dHBzOi8vcGF0Y2gubXNnaWQubGluay8yMDI2MTEwMzA4MTQ0NC4xOTgzMDcxLTEtemhlbmd4
aW5nZGFAaXNjYXMuYWMuY24KPiAKPiBDaGFuZ2VzIGluIHY0Ogo+IC0gQWRkZWQgQ29ub3IncyBS
LWIgdG8gdGhlIGJpbmRpbmcuCj4gLSBNYWtlIGV4aXQgY2FsbGJhY2sgYWx3YXlzIHN1Y2Nlc3Mg
dG8gcHJldmVudCBQSFkgc3RhdGUgbWFjaGluZSBkZXN5bmMKPiAgIHdpdGggY2xrL3JzdCBzdGF0
ZSBhcyBzdWdnZXN0ZWQgYnkgU2FzaGlrby4KPiAtIFJlLXdyYXAgc29tZSBjb21tZW50cyB0YXJn
ZXR0aW5nIGZ1bGwgODAgY29sdW1ucy4KPiAtIFVzZSBkZXZfZXJyX3Byb2JlIGZvciBQSFkgY3Jl
YXRpb24gZXJyb3IgaGFuZGxpbmcsIHRvIHByZXZlbnQgc3BhbW1pbmcKPiAgIHRoZSBrZXJuZWwg
bG9nIHdpdGggLUVQUk9CRV9ERUZFUi4KPiAKPiBDaGFuZ2VzIGluIHYzOgo+IC0gUmUtYWRkIGF2
ZGQzMy11c2IzLXN1cHBseSB0byB0aGUgcmVxdWlyZWQgRFQgcHJvcGVydGllcyBsaXN0Lgo+IC0g
QWRkIHJlZyB0byB0aGUgcmVxdWlyZWQgRFQgcHJvcGVydGllcyBsaXN0LCBhcyB0aGlzIGlzIGEg
TU1JTwo+ICAgcGVyaXBoZXJhbC4KPiAtIFVzZSBmc2xlZXAoKSB0byByZXBsYWNlIHVkZWxheSgp
LCBhbmQgYWRkIHByb3BlciBpbmNsdXNpb24gb2YKPiAgIGxpbnV4L2RlbGF5LmggZm9yIHRoaXMg
ZnVuY3Rpb24uIChmc2xlZXAoKSBzdWdnZXN0ZWQgYnkgRHJldyBhbmQKPiAgIGluY2x1c2lvbiBz
dWdnZXN0ZWQgYnkgU2FzaGlrbykKPiAtIEFkYXB0IERyZXcncyBzdWdnZXN0aW9uIG9uIHRoZSB3
b3JkaW5nIG9mIHRoZSBjb21taXQgbWVzc2FnZSdzIDJuZAo+ICAgcGFyYWdyYXBoLgo+IAo+IENo
YW5nZXMgaW4gdjI6Cj4gLSBMaWZ0ZWQgYXZkZDMzLXVzYjMtc3VwcGx5IGZyb20gcmVxdWlyZWQg
RFQgcHJvcGVydGllcyBsaXN0Lgo+IC0gUmVtb3ZlZCB1bnJlZmVyZW5jZWQgcmVnaXN0ZXIgbmFt
ZXMuCj4gLSBDaGFuZ2VkIHRoZSBiZWhhdmlvciB0byBsZWF2aW5nIGJ1cyBjbG9jayBvbiBpbnN0
ZWFkIG9mIGJpbmRpbmcgaXQgdG8KPiAgIHRoZSByZWdtYXAuCj4gLSBSZW1vdmVkIGVhcmx5IHJl
dHVybiBmb3IgcmVzZXQgZGVhc3NlcnQgZmFpbHVyZSBpbiBwaHkgZXhpdCBjYWxsYmFjay4KPiAt
IFR3ZWFrZWQgdGhlIEtjb25maWcgaXRlbSAocmVtb3ZlZCBkZWZhdWx0IHZhbHVlIGFuZCBhZGRl
ZCAic2VsZWN0Cj4gICBSRUdNQVBfTU1JTykuCj4gCj4gLS0tCj4gSWNlbm93eSBaaGVuZyAoMik6
Cj4gICAgICAgZHQtYmluZGluZ3M6IHBoeTogYWRkIFQtSGVhZCBUSDE1MjAgVVNCIFBIWQo+ICAg
ICAgIHBoeTogYWRkIGEgZHJpdmVyIGZvciBULUhlYWQgVEgxNTIwIFVTQiBQSFkKPiAKPiAgLi4u
L2JpbmRpbmdzL3BoeS90aGVhZCx0aDE1MjAtdXNiLXBoeS55YW1sICAgICAgICAgfCAgNzUgKysr
KysrKysrCj4gIGRyaXZlcnMvcGh5L0tjb25maWcgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHwgICAxICsKPiAgZHJpdmVycy9waHkvTWFrZWZpbGUgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgfCAgIDEgKwo+ICBkcml2ZXJzL3BoeS90aGVhZC9LY29uZmlnICAgICAgICAgICAg
ICAgICAgICAgICAgICB8ICAxMSArKwo+ICBkcml2ZXJzL3BoeS90aGVhZC9NYWtlZmlsZSAgICAg
ICAgICAgICAgICAgICAgICAgICB8ICAgMiArCj4gIGRyaXZlcnMvcGh5L3RoZWFkL3BoeS10aDE1
MjAtdXNiLmMgICAgICAgICAgICAgICAgIHwgMTc2ICsrKysrKysrKysrKysrKysrKysrKwo+ICA2
IGZpbGVzIGNoYW5nZWQsIDI2NiBpbnNlcnRpb25zKCspCj4gLS0tCj4gYmFzZS1jb21taXQ6IDY2
MjhlN2Q0YzZiMjVjOGQxOGYxMzQ1ZTNhMjBkMjE4MjlhYWU3ZTQKPiBjaGFuZ2UtaWQ6IDIwMjYx
MTI2LWI0LXRoMTUyMC11c2ItcGh5LTNjZTUzNjk1MWM1YQo+IAo+IEJlc3QgcmVnYXJkcywKPiAt
LSAgCj4gSWNlbm93eSBaaGVuZyA8emhlbmd4aW5nZGFAaXNjYXMuYWMuY24+CgoKLS0gCmxpbnV4
LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
