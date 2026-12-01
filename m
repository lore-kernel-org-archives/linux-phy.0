Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734A4606A31A
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 10:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uc7LnpkZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=b8G2R9v2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ljPFh5Js/54Q9aVpYLelC/sYVLrV7OyHFcWe6mPyNyE=; b=Uc7LnpkZP9MNjgi2W4EnGKG7C3
	G7m+K4Y4AO3qW1CuwdIR+U5e3dxcdTvDypGSO8aezhET613a1TIhH9jPR8gI/U2VEMXM4M2kRsCvy
	lkisUmIUxsZErFF8CRzJS+FuGldvzn8kpHdoq/sdMeMxqqjPs95axp7zGEz0ocI4r5gQgqOf1gexU
	kwpN8DeqQIKukxRV3/nRjmmg661c2XBt2n4egLn6VhkYmHfZTD8QbHtkidFSlw9Efng4WW2NYOGXA
	JoWHQx6klWJODGpbcKfUbMyGzJXgD5nKH6NEPn/9swo8smwN8mI8kKrfZeTw3SiXQSUL87opM2hYw
	1Rx8CBiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLOZ-00000007S6Y-0Ccc;
	Tue, 01 Dec 2026 10:47:35 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLOV-00000007S5X-0rlm
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 10:47:33 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c506a231b88so1531077466b.3
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 02:47:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122049; cv=none;
        d=google.com; s=arc-20260327;
        b=LPg1dAsjcq/PUgFssO7kjOQfuUxpOIY73T7pmCrkCi8FxTL1J92yACyJclxND1jiNB
         Iq7jJEHqhVgxItfqOHDX4Ip49TrWsJttZkRMfp2CBaYwKibkYRl24tAamXMFcmrqbHKx
         TgLiIOuCtXgVEVl8YNgbzZAC8epZacUq+Wbx8q6+B1FaC/Rv44vz0dxeIZF0PqEFjRzO
         rGm41jdJUc3fq7/wRz9aBras4ToqGQWLkP4wLgzkAbX3MxYcbVJzcpEdRI1htzbPpjG+
         FtkRDeSJytiz8o/y4PXkffyh7BBQ2UnTUaQu3gkWtEK8H23Yf0+2Vo/jl8p/YDyS291C
         hxww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zVgynhALSfUj81bKd2/5wPx3mptDpuyqNVDUbLJiiwA=;
        fh=0hi6MzfkU6kXv6FSVHS1m+d4tM3wqHRHS0b9ZBktmP8=;
        b=KkTY7FWvD+y0FnS1pgJocHFroBJg1HHlghCOztV6YIyMK3sfjnsuDjE/D74eTYwoZD
         vsb/7uQNYEeL/v+rKsC7ICYMucXd2w1VmBxfT6mqm8aLMQZVukU/BUvn3boeaGhfGVKZ
         RAm5JEkknbQog4VNMx2F31JPMv3NY2tEm+EX7GCe1Obwc5aaShdirrY5QdZk5aO2OEuc
         gUERe9//KmKClb8Ubkpk00mGJg84JsxU9Na+N8u1Z9VqSh6CXCCZmso4IeuZeTm74EnP
         Zqs+SCm1+rnNXiNJHaq6MzGOoA9OH6lMhULyQQkZ3LNOpbOvCNONGocq8yylPhBVMnZq
         PKAQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796122049; x=1796726849; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zVgynhALSfUj81bKd2/5wPx3mptDpuyqNVDUbLJiiwA=;
        b=b8G2R9v2JL81nUUaUTMgatFeRwN7op0JV2sT01prkEXVGGLny8fu01Kyc+YAKXa/z2
         1L6wO6ypV4H480nHFAOLUQfikX3/UCe59C9sAvnr81NxeQz75iaIWJAcWg7MjIJEFfFc
         CKpSRAlQZsrYx0uQrokstrSxq8AGf7dhspGSkQC4pANj4rW05j95qHb4XjgmXUcZWfJS
         EAlrEk0WmqfyM0m2MkHOQWMzSfSpfFRmM1mirol/E53bz08E2UFwYQz0Ecd2+NPUqFl+
         a6gMVkHhabOs1BAqVPglNGNN8IpbDxHQ93hQ/tm7d2HvVPNgkl873N27KGaZp+cX2Gz/
         YjQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122049; x=1796726849;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVgynhALSfUj81bKd2/5wPx3mptDpuyqNVDUbLJiiwA=;
        b=fFGOgJ2fHjPg7usIHFPihD5V/2/J6guT0lw/6/HM25ope1hwagW3B+7LkLG/oGnaPf
         /KEmDIeMTtez9RoNSBFNgnMrqToGzNxXwwES4wrFR9yf9hpTHmRQ9oqXTBvJiXOqaCk1
         KT1RSsKlEUp2HjFk2kndfgj1zFKuwxSwpu5I5cPRRMgrYnfs5hXss29qlHg2x/dcH1xm
         N8rtuira47uHCBgVnsom1O+Q/ismLYN23N5W5uGYqzKSwZcxt3yJJ3Yz2Z597EZ6T2q7
         Txkp/tefqh/vxNSFvOl5+2Z23Ue8gIBttE1ksFal/4CYNjf7oHE1BlJcN2K8bvJecO+T
         lZDw==
X-Forwarded-Encrypted: i=1; AL+hErElrZxdPdFS3ex6w8tVw9Tl56vJm9kJbrx07qOj5y/pt8KyIOoOTaxVhvkckuFgQ3wkIDpIJ2ih5nU=@lists.infradead.org
X-Gm-Message-State: APuU4Z/Aq0IhNdrKlWmtf9HWPzHUBbmUoqHDuFT4IxJIAPC2+HpJszqA
	lEJCZb8ktNn0cwYjid2L1UL+yvqAO8o82eaei8h0cODe7lwdJ7D3ulfjIM5GeOIYHwqkSrmp4eJ
	z0w9oe6n21dYqSqDoBr1+3SRsvzSybdW9UOkGozy7iQ==
X-Gm-Gg: AZFdTZe931LfhPnC2f717YE7jtxj4xJVTOiJ/YyxclfMn8I3UwjcWTUKmsbOps5LhYE
	ElGOyv3XQVp9TsbNuPs5SZAwH27ya1EXIlxhln8W4UQGsKtZ7el0sgj6w3kOCoopOHoyAjaBkFc
	aeXt3WRZeazw9nUunOLmbQXxTNc6YeQIceVc7X1rO76xJ+XRUK6hV5/rNbHvkkc9a3+Df8wPPaz
	iedpnLgBrwKN6PMBiDNANx+pJoGgbCwrm/BByNS/KuK6BNTA5a6AMG9P5wmwmNuuvo4Jh+0S/2x
	mvvIKAvqPVSSRQFtrzhCWo3l3gfjtA6Y6A72K4q67YUudgdZg23A9n1o1LO5Kmqw1tk+lOiYCY3
	kbkAIyhTxkJQ4aP1+j9j+YMLhY0ZsvRKsUE789M4p+pvZ6i7QpuRs4tYt6i3j1vj2dN0EnB+d1E
	WR5eoOz2eu8MguHt8=
X-Received: by 2002:a17:907:8e88:b0:c40:80eb:c543 with SMTP id
 a640c23a62f3a-c513a4347famr3069542666b.4.1796122049245; Tue, 01 Dec 2026
 02:47:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <1766560210-100883-1-git-send-email-shawn.lin@rock-chips.com>
 <1766560210-100883-5-git-send-email-shawn.lin@rock-chips.com>
 <CAKTNdwFfQyMGJQnFU5cwQyOsXvEx4NowOT6n-jPkM4b0zGX50w@mail.gmail.com> <ef863bf1-8a74-4034-a3fe-15cdd4ca5a7f@rock-chips.com>
In-Reply-To: <ef863bf1-8a74-4034-a3fe-15cdd4ca5a7f@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 1 Dec 2026 14:47:10 +0400
X-Gm-Features: Aa3M54or1ozOCGBSVxzLq6mQuDAnzdD9Dd2DaVRXQioz4_BWzQ4vT1gF1ZSjvaw
Message-ID: <CAKTNdwFwJ+8VM2LOsoG3U3xrk5sOYA02atV5dPK0StQZzn-oxA@mail.gmail.com>
Subject: Re: [PATCH 4/5] phy: rockchip-snps-pcie3: Check more sram init status
 for RK3588
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Vinod Koul <vkoul@kernel.org>, 
	linux-pci@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-phy@lists.infradead.org, Heiko Stuebner <heiko@sntech.de>, 
	Neil Armstrong <neil.armstrong@linaro.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_024731_283385_74B87A2B 
X-CRM114-Status: GOOD (  28.27  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgU2hhd24sCgpPbiBUdWUsIERlYyAxLCAyMDI2IGF0IDE6NTHigK9QTSBTaGF3biBMaW4gPHNo
YXduLmxpbkByb2NrLWNoaXBzLmNvbT4gd3JvdGU6Cj4KPiDlnKggMjAyNi8xMS8xMyDmmJ/mnJ/k
upQgMTY6NDYsIEFsZXhleSBDaGFya292IOWGmemBkzoKPiA+IEhpIFNoYXduLAo+ID4KPiA+IE9u
IFdlZCwgRGVjIDI0LCAyMDI1IGF0IDExOjEw4oCvQU0gU2hhd24gTGluIDxzaGF3bi5saW5Acm9j
ay1jaGlwcy5jb20+IHdyb3RlOgo+ID4+Cj4gPj4gQWxsIHRoZSBsb3dlciA0IGJpdHMgc2hvdWxk
IGJlIGNoZWNrZWQgd2hpY2ggc2hvd3MgdGhlIG1wbGx4X3N0YXRlLgo+ID4+Cj4gPj4gU2lnbmVk
LW9mZi1ieTogU2hhd24gTGluIDxzaGF3bi5saW5Acm9jay1jaGlwcy5jb20+Cj4gPj4gLS0tCj4g
Pj4KPiA+PiAgIGRyaXZlcnMvcGh5L3JvY2tjaGlwL3BoeS1yb2NrY2hpcC1zbnBzLXBjaWUzLmMg
fCAyICstCj4gPj4gICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24o
LSkKPiA+Pgo+ID4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9yb2NrY2hpcC9waHktcm9ja2No
aXAtc25wcy1wY2llMy5jIGIvZHJpdmVycy9waHkvcm9ja2NoaXAvcGh5LXJvY2tjaGlwLXNucHMt
cGNpZTMuYwo+ID4+IGluZGV4IGY1YTVkMGFmLi42Y2MzOGUzIDEwMDY0NAo+ID4+IC0tLSBhL2Ry
aXZlcnMvcGh5L3JvY2tjaGlwL3BoeS1yb2NrY2hpcC1zbnBzLXBjaWUzLmMKPiA+PiArKysgYi9k
cml2ZXJzL3BoeS9yb2NrY2hpcC9waHktcm9ja2NoaXAtc25wcy1wY2llMy5jCj4gPj4gQEAgLTQz
LDcgKzQzLDcgQEAKPiA+PiAgICNkZWZpbmUgUkszNTg4X1BDSUUzUEhZX0dSRl9QSFkwX0xOMV9D
T04xICAgICAgMHgxMTA0Cj4gPj4gICAjZGVmaW5lIFJLMzU4OF9QQ0lFM1BIWV9HUkZfUEhZMV9M
TjBfQ09OMSAgICAgIDB4MjAwNAo+ID4+ICAgI2RlZmluZSBSSzM1ODhfUENJRTNQSFlfR1JGX1BI
WTFfTE4xX0NPTjEgICAgICAweDIxMDQKPiA+PiAtI2RlZmluZSBSSzM1ODhfU1JBTV9JTklUX0RP
TkUocmVnKSAgICAgICAgICAgICAocmVnICYgQklUKDApKQo+ID4+ICsjZGVmaW5lIFJLMzU4OF9T
UkFNX0lOSVRfRE9ORShyZWcpICAgICAgICAgICAgICAoKHJlZyAmIDB4ZikgPT0gMHhmKQo+ID4K
PiA+IFRoaXMgYnJlYWtzIFBDSWUzeDQgb24gbXkgUmFkeGEgUk9DSyA1Qiwgd2hpY2ggdGhlbiBj
YW5ub3QgZmluZCBpdHMKPiA+IE5WTWUgcm9vdCBmaWxlc3lzdGVtLiBTZWJhc3RpYW4ncyByb2Nr
Y2hpcC1kZXZlbCBicmFuY2ggY2FycmllcyB0aGlzCj4gPiBzZXJpZXMsIGFuZCBrZXJuZWxzIGJ1
aWx0IGZyb20gaXQgZmFpbCB3aXRoOgo+ID4KPiA+ICAgIHBoeSBwaHktZmVlODAwMDAucGh5LjEz
OiBsb2NrIGZhaWxlZCAweDcsIGNoZWNrIGlucHV0IHJlZmNsayBhbmQgcG93ZXIgc3VwcGx5Cj4g
PiAgICByb2NrY2hpcC1kdy1wY2llIGE0MDAwMDAwMC5wY2llOiBwaHkgbG9jayBmYWlsZWQKPiA+
ICAgIHJvY2tjaGlwLWR3LXBjaWUgYTQwMDAwMDAwLnBjaWU6IHByb2JlIHdpdGggZHJpdmVyIHJv
Y2tjaGlwLWR3LXBjaWUKPiA+IGZhaWxlZCB3aXRoIGVycm9yIC0xMTAKPiA+Cj4gPiBUaGUgUksz
NTg4IFRSTSAoVjEuMCwgUGFydCAxKSBkZXNjcmliZXMgUENJZTNQSFlfR1JGX1BIWXswLDF9X1NU
QVRVUzEKPiA+IGFzIGZvbGxvd3M6Cj4gPgo+ID4gICAgYml0IDAgICAgIHNyYW1faW5pdF9kb25l
Cj4gPiAgICBiaXQgMSAgICAgcGNzX3B3cl9lbiAgICAgKHJlc2V0IHZhbHVlIDEpCj4gPiAgICBi
aXQgMiAgICAgcG1hX3B3cl9lbiAgICAgKHJlc2V0IHZhbHVlIDEpCj4gPiAgICBiaXQgMyAgICAg
bXBsbGFfc3RhdGUKPiA+ICAgIGJpdHMgNTo0ICByZXNlcnZlZAo+ID4gICAgYml0IDYgICAgIG1w
bGxiX3N0YXRlCj4gPgo+ID4gU28gdGhlIGxvd2VyIGZvdXIgYml0cyBhcmUgbm90IGFsbCBQTEwg
c3RhdGVzOiBiaXRzIDEgYW5kIDIgYXJlIHBvd2VyCj4gPiBzd2l0Y2ggZW5hYmxlcywgYW5kIHRo
ZSBvbmx5IFBMTCBhbW9uZyB0aGVtIGlzIE1QTExBLCB3aGlsZSBNUExMQiBpcwo+ID4gYml0IDYu
Cj4gPgo+ID4gT24gdGhpcyBib2FyZCBNUExMQSBpcyBvZmYgZXZlbiBvbiBhIHdvcmtpbmcgbGlu
ay4gV2l0aCB0aGlzIHBhdGNoCj4gPiByZXZlcnRlZCwgUEhZMF9TVEFUVVMxIGFuZCBQSFkxX1NU
QVRVUzEgYm90aCByZWFkIDB4NDcgb25jZSB0aGUgbGluawo+ID4gaGFzIHRyYWluZWQgYXQgOCBH
VC9zIHg0OiBTUkFNIGluaXRpYWxpc2VkLCBNUExMQiBydW5uaW5nLCBNUExMQSBvZmYuCj4gPiBX
aGVuIHRoZSBjaGVjayBmYWlscyB0aGV5IHJlYWQgMHg3LCBzbyBuZWl0aGVyIFBMTCBpcyBydW5u
aW5nIHlldCBhdAo+ID4gdGhhdCBwb2ludCwgYW5kIGNoZWNraW5nIGZvciBNUExMQiBpbnN0ZWFk
IHdvdWxkIGZhaWwgdG9vLgo+Cj4KPiBTb3JyeSBmb3IgbGF0ZSByZXNwb25zZS4gbXBsbGEgaXMg
Zm9yIEdlbjEgYW5kIEdlbjIsIGFuZCBtcGxsYiBpcyBmb3IKPiBHZW4zLiBTbyB5b3Ugb2JzZXJ2
ZWQgbXBsbGEgb2ZmIG9uIGEgd29ya2luZyBsaW5rIGJlY2F1c2UgdGhlIGxpbmsKPiBpcyBpbiBH
ZW4zLiBPdGhlcndpc2UsIGluIEdlbjEgb3IgR2VuMiBsaW5rLCBtcGxsYSBzaG91bGQgd29yayBp
bnN0ZWFkCj4gb2YgbXBsbGIuIFNvIGJlZm9yZSBpbml0aWFsaXppbmcgbGluaywgbXBsbGEgc2hv
dWxkIGJlIGNoZWNrZWQgaW4KPiBnZW5lcmFsLiBDb3VsZCBtcGxsYV9zdGF0ZSA9IDEgaWYgd2Ug
YWxsb3cgbW9yZSB0aW1lb3V0IGhlcmUsIG9yIGl0Cj4gbmV2ZXIgaGFwcGVuZWQ/CgpNUExMQSBu
ZXZlciBzZXRzIGluIHRoZSBjYWxpYnJhdGUgd2luZG93OiBwb2xsaW5nIFBIWXswLDF9X1NUQVRV
UzEgZm9yCjJzIHRoZXJlIHJlYWRzIDB4MDcgdGhyb3VnaG91dC4gSXQgY29tZXMgdXAgYWJvdXQg
MW1zIGFmdGVyIGNhbGlicmF0ZQpyZXR1cm5zLCB3aGVuIHJvY2tjaGlwX3BjaWVfcHJvYmUoKSBn
b2VzIG9uIHRvCnJvY2tjaGlwX3BjaWVfY2xrX2luaXQoKSBhbmQgdGhlIFJDIHNldHVwLiBEdXJp
bmcgdHJhaW5pbmcgYm90aCBQTExzCmFyZSBicmllZmx5IG9uICgweDRmKSwgdGhlbiBNUExMQSBv
bmx5ICgweDBmKSBmb3IgYWJvdXQgMTAwIG1zLCB0aGVuCk1QTExCIG9ubHkgKDB4NDcpIG9uY2Ug
dGhlIGxpbmsgcmVhY2hlcyBHZW4zIHg0LgoKVGhlIEJTUCBrZXJuZWwgZW5hYmxlcyB0aGUgY29u
dHJvbGxlciBjbG9ja3MgYmVmb3JlIHBoeV9pbml0KCkgYW5kCnBoeV9jYWxpYnJhdGUoKSwgd2hp
bGUgcGF0Y2ggMS81IGNhbGxzIHBoeV9jYWxpYnJhdGUoKSBiZWZvcmUKcm9ja2NoaXBfcGNpZV9j
bGtfaW5pdCgpLiBJcyB0aGF0IHdoeSBNUExMQSBpcyBzZXQgaW4gdGhlIHZlbmRvcgprZXJuZWwg
YnV0IG5vdCBoZXJlPwoKQmVzdCByZWdhcmRzLApBbGV4ZXkKCi0tIApsaW51eC1waHkgbWFpbGlu
ZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
