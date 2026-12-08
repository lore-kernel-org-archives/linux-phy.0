Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C41C606A32D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 21:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ss5jQ2rk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=OS0ek5Jd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FDR5/5q6HRRqlooJaU6Wz+0ax+LA7lkhmDgujPpwlt8=; b=Ss5jQ2rkPPqCN9NU6FQpBnIpxc
	Dh4GOXjj/oX12VkexLpjKhXVRsw54EJSlRsuM7LF050kIfgmG/woAT7B/mszgVOE2LqP72ZVXEHDa
	5Xa72ACz726kf1EIA2qKYR7meYZ2BHjfmmFpjvwRNq6SOwP2i/9CQjV9ZYNev7qWxl8YkEKOPzGs2
	eAWP6RiuEkogsVgeTYNsA2jC7YNc5RzkCM9eER7rmMaG6HXGj0Apqoe1lFr/TYIeUtGGy8X4Tktnh
	rKXDrKd6gaVwH5g4RBAnKxWyDUA8oKB0rcsDBkRFB0gDOD0+b6UttzTFpym/X55FYYc0GHMhneZiE
	DYLT2HPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2Zi-0000000ANor-14Jb;
	Tue, 08 Dec 2026 21:18:14 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2ZY-0000000ANm3-22mr;
	Tue, 08 Dec 2026 21:18:06 +0000
Received: from turing.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id C00B740175;
	Wed,  9 Dec 2026 08:17:54 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796764675;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bh27L4EE43ohx9MDqWvrmN4yCR6MWyOzU+MFVR/Q1pk=;
	b=OS0ek5JdRvjqqXQeWVZNlZZdLkZQZdqg78gZQJu5nhvZ8hcUFEkmRreSf65opi1s8VdPN/
	4cqfK/VWIMaHVAGeO3kt4VmMhRyBaWm6A75Ir8bm4Pbnw0GyLac5zT9acZimKUmboB6/em
	LZXW5R6BJEfdgf446AZTulbWdz4yPNOOpHrj/JF3gLiZajalKiNEHBR2RM2IA2/YkQA/wk
	WL3iMgcxLQfNxIELFwNyyf42xF50mpJjx8lLMkGwmLCj5CEnLbkgOjYv5PVcJ7aHeMp0ru
	ifx1bLAW7Jqlx9QBRLH+YkU+q5r2xq5+w5lYCgUZEfXsLp73jHrZjI/GkrdleQ==
Message-ID: <632bd6e9e0945284abf2868c14853baf6c6928c5.camel@d-silva.org>
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0
 host nodes
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,  Manivannan Sadhasivam	 <mani@kernel.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Greg Kroah-Hartman	
 <gregkh@linuxfoundation.org>, Alan Stern <stern@rowland.harvard.edu>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland	 <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 Andre Przywara	 <andre.przywara@arm.com>, Daniel Golle
 <daniel@makrotopia.org>, Enzo Adriano	 <enzo.adriano.code@gmail.com>,
 linux-phy@lists.infradead.org, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 	linux-sunxi@lists.linux.dev,
 linux-usb@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 08:17:54 +1100
In-Reply-To: <20261208104234.386491-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261130011623.3475209-1-alastair@d-silva.org>
	 <20261130011623.3475209-6-alastair@d-silva.org>
	 <20261208104234.386491-1-vinicius.eduardo.pedrosa@gmail.com>
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_131804_970843_03E5A703 
X-CRM114-Status: GOOD (  14.82  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTEyLTA4IGF0IDA3OjQyIC0wMzAwLCBWaW5pY2l1cyBQZWRyb3NhIHdyb3Rl
Ogo+IEhpIEFsYXN0YWlyLAo+IAo+IE9uIE1vbiwgTm92IDMwLCAyMDI2IGF0IDEyOjE2OjE5UE0g
KzExMDAsIEFsYXN0YWlyIEQnU2lsdmEgd3JvdGU6Cj4gPiArIHVzYnBoeTogcGh5QDQxMDA0MDAg
ewo+ID4gKyBjb21wYXRpYmxlID0gImFsbHdpbm5lcixzdW42MGktYTczMy11c2ItcGh5IjsKPiAK
PiBGb2xsb3dpbmcgUm9iJ3MgY29tbWVudCBvbiAxLzksIEkndmUgcHJlcGFyZWQgYSByZXZpc2Vk
IGJpbmRpbmcKPiAobm90IHBvc3RlZCB5ZXQpIHRoYXQgcmVxdWlyZXMgQ0xLX0JVU19PVEcgZm9y
IEE3MzMgYW5kIGtlZXBzIHRoZSBEMQo+IGZhbGxiYWNrLgo+IAo+IFlvdXIgRFRTSSBhbHJlYWR5
IHByb3ZpZGVzIHRoZSBidXMgY2xvY2suIFlvdSBtZW50aW9uZWQgaW4geW91ciByZXBseQo+IHRv
IDEvOSB0aGF0IHlvdSB3b3VsZCBrZWVwIHRoZSBEMSBmYWxsYmFjay4gVGhlIGNvbXBhdGlibGUg
aW4gNS85Cj4gZG9lc24ndCBoYXZlIGl0IHlldCwgc28gY291bGQgeW91IGFkZCBpdCBpbiB5b3Vy
IG5leHQgcmV2aXNpb24/Cj4gCj4gwqDCoMKgIGNvbXBhdGlibGUgPSAiYWxsd2lubmVyLHN1bjYw
aS1hNzMzLXVzYi1waHkiLAo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICJhbGx3
aW5uZXIsc3VuMjBpLWQxLXVzYi1waHkiOwo+IAo+IEkgY2hlY2tlZCB0aGUgQTdaIGFuZCBBN1Mg
RFRCcyBhZ2FpbnN0IHRoZSByZXZpc2VkIGJpbmRpbmcgb24gdG9wIG9mCj4gRW56bydzIEE3MzMg
dHJlZSBhbmQgeW91ciA1LzkuIEJvdGggcGFzcyBkdGJzX2NoZWNrIHdpdGggdGhlIGZhbGxiYWNr
Cj4gYWRkZWQsIGFuZCBib3RoIGZhaWwgd2l0aG91dCBpdC4gVGhpcyB3YXMgYSBob3N0IGNoZWNr
IG9ubHkuCj4gCj4gVGhlIGJ1cyBjbG9jayBwYXJ0IG9mIHRoZSByZXZpc2VkIGJpbmRpbmcgZm9s
bG93cyB5b3VyIDEvOS4gV291bGQgeW91Cj4gYmUgaGFwcHkgdG8gYmUgY3JlZGl0ZWQgd2l0aCBD
by1kZXZlbG9wZWQtYnkgZm9yIGl0PyBJZiBzbywgY291bGQgeW91Cj4gYWxzbyBjb25maXJtIHlv
dXIgU2lnbmVkLW9mZi1ieT8KPiAKPiBUaGFua3MsCj4gVmluaWNpdXMKCkhpIFZpbmljaXVzLAoK
WWVzLCBJIHdpbGwgaW5jbHVkZSBib3RoIHRoZSBgYWxsd2lubmVyLHN1bjIwaS1kMS11c2ItcGh5
YCBmYWxsYmFjayBhbmQKdGhlIGBidXNgIChgQ0xLX0JVU19PVEdgKSBjbG9jayBpbiB2MyBvZiB0
aGUgRFRTSSBwYXRjaC4KCkkgYW0gaGFwcHkgd2l0aCBgQ28tZGV2ZWxvcGVkLWJ5OmAgZm9yIHRo
ZSBidXMgY2xvY2sgYmluZGluZyBjaGFuZ2U6CgpTaWduZWQtb2ZmLWJ5OiBBbGFzdGFpciBEJ1Np
bHZhIDxhbGFzdGFpckBkLXNpbHZhLm9yZz4KCk9uY2UgeW91IHBvc3QgdjMsIEkgY2FuIHRlc3Qg
aXQgb24gdGhlIE9yYW5nZVBpIDQgUHJvIGFuZCBzZW5kIGEKVGVzdGVkLWJ5LgoKQ2hlZXJzLAoK
LS3CoApBbGFzdGFpciBEJ1NpbHZhCgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgt
cGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtcGh5Cg==
