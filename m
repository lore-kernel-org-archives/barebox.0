Delivery-date: Fri, 11 Dec 2026 18:38:57 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xc4a9-000wUi-2d
	for lore@lore.pengutronix.de;
	Fri, 11 Dec 2026 18:38:57 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 46608200B8F
	for <lore@pengutronix.de>; Fri, 11 Dec 2026 18:38:53 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=YsUWd35D;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=PjqiFMhj;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797010733;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=I9vxfDwBlp1fTUND8VuHJR96ztczgjZfRLi9sHgTog8=;
	b=fOHG4WwL2lS15tfyrZzgLBvVaId/ozYMpjHaw0xB5QV8MulagMvltnR9RX20piyBLo7d+V
	I8ekmJQrnI28j2LoEwECInEQPT3gdr8QlgCu+U4ZdasbYtxpE68q6xeBsmyAj+TclFgfYc
	1Wm/flqHIardQMlJ8g9f7dDlURlrHMBfYfNYKquz3IKDkA5l0XUgtQhHH9PJS8KtgiyOoY
	Dkw92UlAVhbG39mhWGxDLzn4uB8qSeJvjNDOSZYX9z3wnvGWwFh3X58Oqf4KOkKQsz3upQ
	7NJhQ7yZIif4CNlNHTpGUkeIC6yKSaxcGVp+XyU6jx+cww6EX121l5ze22mdFg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=YsUWd35D;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=PjqiFMhj;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797010733; a=rsa-sha256;
	cv=pass;
	b=Bad1xMsjQjmFYTzRotFCvzMGl+paWbLSHxdepfT/ieCqvUgF3gC1xdBgEJlt0+OF8ke/5n
	Htr4ZAT1FprJQ8ffZ9qbnO6bYec6aHWMURD2STTMeduY/dmhBvg2eBuBQbCySaW/JkYUVp
	Vv9vLZAPRa7CwJM/r47TF1ZMPIhaQ4VB6yXYmL3al5jZdZlvtxDSdF58jzBdq6GW7GmFjW
	Z8g5dcrUhaYKWtlvATnJSWlBWTRqsTVg+8y/E3dF7x7azdF8xJJHAdssVdeqGVKc6KUZnE
	mQo3Cp6JtUxSSU3ovvOPqMSg0qDaUpji1DAoWsVkO/na7jAFmx6AketUnnhNIA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I9vxfDwBlp1fTUND8VuHJR96ztczgjZfRLi9sHgTog8=; b=YsUWd35DvbJSB9
	qyGBwcc00Oa6kS3y4NyfYHxSNSz2SvY+Dr24HEKVLobW82KKkcR7SLuV/TSnjKyEjdu3u7UDwWaqt
	fPN6rJ4REiOQ2/AWNUicdCM7Fypxurlln4JyyPNDyyg8fCH95YoCgmRclpVvPRRVajaxUNrVBsKUz
	UN2ha5FK89m44ksswv8b0brpTmook4+vUgt0Hy42zOP9xZEqjEqHS++QHVtGjdx/axOUgh0QS1cFE
	FkNWQp2i1GE4bi9/mkQzoZDYZmjy8D3m4T0+xEiWVMFKXvh+10JZV8Y5sfQchSbohIY38/nimI3Gg
	1lnaTVChaR4cDAG7rwhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Z4-00000001UQB-1fI8;
	Fri, 11 Dec 2026 17:37:50 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Z1-00000001UPa-0Aq6
	for barebox@lists.infradead.org;
	Fri, 11 Dec 2026 17:37:49 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6D8D020128A;
	Fri, 11 Dec 2026 18:37:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797010660;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I9vxfDwBlp1fTUND8VuHJR96ztczgjZfRLi9sHgTog8=;
	b=PjqiFMhjb//aNEleLIWlaYDkdhif/RdLLxUBrlTvIpx3O5NXtQV//syEKG6m3+ENDkHwAC
	6Av8n+3nSBWOx0LvkqNwOT9Gtm3mZrvlKpU7M6BV0AKLVkSyjCx8Foc0IKM5bQsFWXt8Qa
	5YBgnbgl+o8woCLLd5+ZQHCzNtQc1J1Mz1Yljgw4U/12n+MexwGodr7WgMD7HCWkscZwDQ
	ux4EVEAEerapvkho0P39OK1AeOBcie/Y0AfUhKrlwoURr/UTBGw41+ekmyfObMmWFK/ppj
	skKfIVmhkWHuFNBU8qb9kWz4mudl9BNQ6egc3R4OGFB6BwZZNaeduZZUyYMOXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797010660;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I9vxfDwBlp1fTUND8VuHJR96ztczgjZfRLi9sHgTog8=;
	b=T9rvYYkq4+1A0EV+mg3KBZleSWJoRsELCw0XmCAuC4v+msiKeFLtOgoAoqZKwsVLmRRNZD
	Wz2h8YNtt8tAqSQ/kEdceT6+Tq0j+68oLfmVWoAmtRkBCPvxcZ/42Dkahh4ImwpnS4lmM3
	CWecELKQv4vMPyremUs2UDlNYrXjHvDA0VZ2tH7xOOpLycowoVh66/Jikn5R3aXJBvjpJR
	AtAfIue0FAYbd46OBxtl7dCMZwNSgFO0XhWD+XiIHFKehr5BngXGWscwe+exkgyPzZMDt2
	JdgBfLF3bCn4eyQ38SZOWDdrjAlZgSUYgdF8VpqYdoMBx64qbkBM9bwqOR0r6g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797010660; a=rsa-sha256;
	cv=none;
	b=ABvksEoiGMLoykOyghi+QXtX/KA2nEBo4s6fR54AplN6rzhYV7wqQWte+aCdsgGPw1WQen
	pdt/8Ls+FBHf1XklAesf5wJku20b3TwpD31J1GB0lRQogZ4PQbdPJ2BNLCy4cyRl7BSQHv
	CVXWhnmAukgHSbNkx6U7nEEsoUouDnXbyewzLwjoWbbK521okQjYOHuhjKXS+QOkdROy0H
	7oXSQXbybDNrC863tDKWnWRj1tHGjaOKDFnCvNTXHJCeXpn6tVevw73pVjY+ex8KlFAsVV
	AKwjzpbAbqjfkzRiYaltA+hqlm+Nji1oPjdCadsehIt8DJdootzIKgk4p/XBCA==
Message-ID: <f5107ada-7bb9-4b0b-9fdd-1fe82b731239@pengutronix.de>
Date: Fri, 11 Dec 2026 18:37:39 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: barebox: 2026.11 on ls1026A baesed board failing
To: Renaud Barbier <Renaud.Barbier@ametek.com>,
 Barebox List <barebox@lists.infradead.org>
References: <MN2PR07MB64165327AE77229B58AB49A9EC552@MN2PR07MB6416.namprd07.prod.outlook.com>
 <23fad1ab-a62a-471f-81c0-6619dd8c72ad@pengutronix.de>
 <MN2PR07MB64163B779B5163750D27E6C2EC532@MN2PR07MB6416.namprd07.prod.outlook.com>
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <MN2PR07MB64163B779B5163750D27E6C2EC532@MN2PR07MB6416.namprd07.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_093747_243891_15926F96 
X-CRM114-Status: GOOD (  19.19  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Renaud, On 12/11/26 6:32 PM, Renaud Barbier wrote: >
    Indeed, we use a LS1026A on which we have run barebox since 2022.09 Ah good
    to know. Might be worth a patch to the docs. The naming scheme of the layerscape
    parts is not self explanatory. 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: urldefense.com]
                             [URI: pengutronix.de]
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 DMARC_MISSING          Missing DMARC policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Rspamd-Queue-Id: 46608200B8F
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.71 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:900:1d::77:received,2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	REDIRECTOR_URL(0.00)[urldefense.com];
	FORGED_RECIPIENTS(0.00)[m:Renaud.Barbier@ametek.com,m:barebox@lists.infradead.org,s:lore@pengutronix.de];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[3];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FORGED_SENDER_FORWARDING(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_DN_ALL(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	FORGED_RECIPIENTS_FORWARDING(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: f3ck5jwa8jhd86duouciqq8qapyjpaww

Hello Renaud,

On 12/11/26 6:32 PM, Renaud Barbier wrote:
> Indeed, we use a LS1026A on which we have run barebox since 2022.09

Ah good to know. Might be worth a patch to the docs. The naming scheme
of the layerscape parts is not self explanatory.

> The only message I see: 
> hash mismatch, refusing to decompress
> 
> I will not be able to the enable more messages for a while as I need to restore the gear that allowed me to program the boot flash.
> I will provide you the information  as soon as I can.

Ouch, sorry to hear that the update bricked it. :/

Adding Steffen to CC, who I think had recently tested the LS1046A (I
think with v2026.10.0?)

Cheers,
Ahmad

> 
> 
>> -----Original Message-----
>> From: Ahmad Fatoum <a.fatoum@pengutronix.de>
>> Sent: 11 December 2026 16:35
>> To: Renaud Barbier <Renaud.Barbier@ametek.com>; Barebox List
>> <barebox@lists.infradead.org>
>> Subject: Re: barebox: 2026.11 on ls1026A baesed board failing
>>
>> ***NOTICE*** This came from an external source. Use caution when replying,
>> clicking links, or opening attachments.
>>
>> Hello Renaud,
>>
>> On 12/9/26 1:36 PM, Renaud Barbier wrote:
>>> Hello,
>>> I rebased a BSP from 2026.03  to 2026.11. The board uses a NXP LS1026A
>>
>> Is this a typo or is it indeed a LS1026A?
>>
>>> The board did not reboot and I got the message: !hash mismatch,
>>> refusing to decompress
>>
>> Can you share the whole log? I think you should see the hashes that were
>> compared. Try also with CONFIG_DEBUG_PBL enabled.
>>
>>>
>>> What could lead to have a hash mismatch? Image build?
>>
>> If not DMA/memory issues, the image may have been truncated. If it's TF-A
>> that fails to verify, compare against sha256sum firmware/ls1046a-bl31.bin.
>>
>> Another thing that's new is CONFIG_DIGEST_SHA256_ARM64_CE in PBL.
>>
>> Cheers,
>> Ahmad
>>
>>>
>>> Thanks.
>>> Renaud Barbier
>>>
>>>
>>>
>>>
>>>
>>
>> --
>> Pengutronix e.K.                  |                             |
>> Steuerwalder Str. 21              |
>> https://urldefense.com/v3/__http://www.pengutronix.de/__;!!HKOSU0g!Am
>> LK8FCRtP2kUFxTqq3bUx8ZyvesNcorkdgsX8H-P56b-
>> DoZdBoWsCbdio0DkDA5YD-8c8NOFuTDQfeYQ9LiswmJA8A$   |
>> 31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
>> Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



